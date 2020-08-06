import 'dart:async';
import 'dart:math';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/dialog/prompt_dialog.dart';
import 'package:bestBrain/dialog/rating_dialog.dart';
import 'package:bestBrain/model/ad/ad_proxy.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/game_model/game_draw_answer_model.dart';
import 'package:bestBrain/model/provider/game_model/game_draw_tip_model.dart';
import 'package:bestBrain/model/provider/remote_config_model.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/pages/game_page/game_tutorial_step1.dart';
import 'package:bestBrain/pages/game_page/game_tutorial_step2.dart';
import 'package:bestBrain/pages/game_page/game_tutorial_step2_light.dart';
import 'package:bestBrain/utils/adjust_helper.dart';
import 'package:bestBrain/utils/image_util.dart';
import 'package:bestBrain/utils/music_play_util.dart';
import 'package:bestBrain/widgets/reward_light_anim.dart';
import 'package:flare_flutter/flare_controls.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:oktoast/oktoast.dart';

import 'package:provider/provider.dart';

import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/provider/paint_board_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/utils/game_helper.dart';
import 'package:bestBrain/utils/tflite_utils.dart';

import 'package:flutter_umplus/flutter_umplus.dart';

import 'package:tutorial_coach_mark/content_target.dart';
import 'package:tutorial_coach_mark/tutorial_coach_mark.dart';
import '../../../utils/translation_helper.dart';
import '../global_model.dart';

class GameModel with ChangeNotifier implements PaintBoardListener {
  TfliteUtils _tfliteUtils;

  PaintBoardModel paintBoardModel;

  GameDrawTipModel gameDrawTipModel;

  GameDrawAnswerModel gameDrawAnswerModel;

  RemoteConfigModel remoteConfigModel;

  ///关卡
  int _customsPass = 0;

  ///提示次数,下一关时自动重新设置，次数用完就不能继续提示。
  int _hintCount = hintCountConfig;

  GameProfileBean _gameProfile;

  GameStatus _gameStatus = GameStatus.normal;

  final GlobalKey gameEffectKey = GlobalKey();

  Timer _timer;

  List resultList;
  List answer;
  Uint8List detectImage;
  bool isContains;

  ///教程遮罩层Key
  GlobalKey overlayKey = GlobalKey();

  //教程步骤Key
  GlobalKey hintKey = GlobalKey();

  BuildContext context;

  bool _isShowTutorial = true;

  GameModel(this.context) {
    this.paintBoardModel = Provider.of<PaintBoardModel>(context, listen: false)..listener = this;
    this.gameDrawTipModel = Provider.of<GameDrawTipModel>(context, listen: false);
    this.gameDrawAnswerModel = Provider.of<GameDrawAnswerModel>(context, listen: false);
    this.remoteConfigModel = Provider.of<RemoteConfigModel>(context, listen: false);

    _loadTflite();
    _loadGameProfile().then((value) {
      gameDrawAnswerModel.loadRangeBoxImage(_gameProfile, context);
      GameHelper.firstShowTutorialDialog(context, _customsPass, _timer);
      _showTipTutorial();
    });
  }

  void _loadTflite() {
    _tfliteUtils = TfliteUtils.instance;
  }

  ///加载当前关卡配置文件
  Future _loadGameProfile() async {
    var sp = await SpUtil.instance;
    _customsPass = sp.getInt(SharedPreferencesKeys.customsPass) ?? 0;
    debugPrint("_loadGameProfile customsPass --> $_customsPass");
    _gameProfile = gameProfileList[_customsPass];

    //事件
    FlutterUmplus.startLevel("${_gameProfile.umentTag}");

    ///打点开启第一关
    if (_customsPass == 0 && !await AdjustHelper.onlyOnceSp(AdjustHelper.open_level_1)) {
      AdjustHelper.adjustTrackEvent(AdjustHelper.open_level_1);
      AdjustHelper.setOnlyOnceSp(AdjustHelper.open_level_1);
    }

    //设置画笔颜色
    paintBoardModel.color = _gameProfile.drawColor;
    notifyListeners();

    //加载标题
    gameDrawAnswerModel.loadTitleExplain(_gameProfile, context);
    //加载答案
    await gameDrawAnswerModel.loadTipAnswer(_gameProfile);

    //配置特定关卡弹出的奖励label
    remoteConfigModel.setupRemoteConfig().then((value) {
      if (_hintCount == hintCountConfig) {
        remoteConfigModel.configLevel(context, _customsPass + 1);
      }
    });
  }

  ///下一个关卡
  void nextLevel() async {
    if (_isAllPassCustoms) {
      PageConfig.instance.startGameCompletePage(context, replace: true);
      return;
    }
    //当在第三关的时候要弹出一个去评价的弹窗。
    if (_customsPass == 2) {
      await showRatingDialog(context);
    }

    //恢复默认配置，并且加载下一关的数据
    _gameStatus = GameStatus.normal;
    _customsPass++;
    debugPrint("nextLevel --> $_customsPass");
    _loadGameProfile().then((value) {
      gameDrawAnswerModel.loadRangeBoxImage(_gameProfile, context);
      _showTipTutorial();
    });

    _hintCount = hintCountConfig;
    onClear();
    paintBoardModel.lock = false;
  }

  ///检测图片
  @override
  void onDetectImage(int paintIndex) async {
    if (!(_tfliteUtils?.isDetectAvailable ?? false)) return;

    ui.Image image = await paintBoardModel.getDetectImage();

    if (TEST_DETECT) {
      var bytes = await image.toByteData(format: ui.ImageByteFormat.png);
      detectImage = bytes.buffer.asUint8List();
      notifyListeners();
    }

    var recognitions = await _tfliteUtils?.detectImage(image, paintIndex, _gameProfile.tfResultCount, _gameProfile.tfThreshold);

    ui.Image rotatedImage;

    //针对胡萝卜,狗骨头，剃毛刀做特殊处理。第一次识别不到情况下进行180度旋转后第二次识别。
    if (recognitions != null) {
      List result = recognitions.map((result) => result['label']).toList().cast();

      if (_gameProfile.answer[0] == "carrot" && !_isContainsAnswer(result)) {
        //针对胡萝卜关卡做180度旋转处理。
        rotatedImage = await ImageUtils.rotatedImage(image: image, angle: pi);
        recognitions = await _tfliteUtils?.detectImage(rotatedImage, paintIndex, _gameProfile.tfResultCount, _gameProfile.tfThreshold);
        rotatedImage.dispose();
      } else if ((_gameProfile.answer[0] == "bone" || _gameProfile.answer[0] == "razor") && !_isContainsAnswer(result)) {
        //针对狗骨头和剃毛刀作45度旋转处理
        for (var i = 1; i < 5; i++) {
          rotatedImage = await ImageUtils.rotatedImage(image: image, angle: i * pi / 4);
          recognitions = await _tfliteUtils?.detectImage(rotatedImage, paintIndex, _gameProfile.tfResultCount, _gameProfile.tfThreshold);
          result = recognitions.map((result) => result['label']).toList().cast();
          if (_isContainsAnswer(result)) {
            break;
          }
        }
        rotatedImage.dispose();
      }
    }

    image.dispose();

    if (recognitions != null) {
      _checkResult(recognitions);
    }
  }

  ///检查结果
  void _checkResult(List recognitions) async {
    if (TEST_DETECT) {
      answer = List.from(_gameProfile.answer);

      resultList = [];
      for (var json in recognitions) {
        var text = await TranslationHelper.translation(context, json['label']);
        var map = Map.from(json);
        map['label'] += ' -> $text';
        resultList.add(map);
      }

      for (int i = 0; i < answer.length; i++) {
        var text = await TranslationHelper.translation(context, answer[i]);
        answer[i] += ' -> $text';
      }

      notifyListeners();
    }

    List list = recognitions.map((result) => result['label']).toList().cast();
    debugPrint("list --> $list");

    _showResult(list);

    notifyListeners();
  }

  bool _isContainsAnswer(List result) {
    bool isContains;

    for (String answer in _gameProfile.answer) {
      if (result.contains(answer)) {
        isContains = true;
        break;
      } else {
        isContains = false;
      }
    }

    return isContains;
  }

  ///显示识别后的结果
  void _showResult(List result) {
    bool isContains = _isContainsAnswer(result);

    if (TEST_DETECT) {
      this.isContains = isContains;
      showToast('$isContains');
      notifyListeners();
    } else {
      if (isContains) {
        ///表示答案正确
        FlutterUmplus.finishLevel("${_gameProfile.umentTag}");
        _gameStatus = GameStatus.correct;
        paintBoardModel.lock = true;
        _hintCount = hintCountConfig;
        onClear();
        gameDrawAnswerModel.passLevel();
        GameHelper.saveCustomsPass(_customsPass + 1);
      } else {
        ///表示答案错误
        umengEvent(name: "game_wrong_v2", label: "${_gameProfile.umentTag}");
        gameDrawTipModel.showDrawTip(DrawTipStatus.wrong);
        _gameStatus = GameStatus.error;
        notifyListeners();
      }
    }
  }

  ///清除画板
  void onClear() {
    umengEvent(name: "game_Clear");
    paintBoardModel.clear();
    gameDrawTipModel.drawTipStatus = DrawTipStatus.noTip;
  }

  void onBottomClear(BuildContext context, FlareControls controls) {
    MusicPlayUtil.playButtonMusic(context);
    if (isShowTutorial) {
      return;
    }
    _gameStatus = GameStatus.normal;
    onClear();
    notifyListeners();
    controls.play("xiangpica", mixSeconds: 0.0);
  }

  void onTopBack(BuildContext context) async {
    umengEvent(name: "game_back");
    MusicPlayUtil.playButtonMusic(context);
    if (isShowTutorial) {
      return;
    }
    Provider.of<GlobalModel>(context, listen: false).tipChangeStr = "";
    await showInterstitialFuture(context);
    failLevelDotEvent();
    PageConfig.instance.startHomePage(context);
  }

  DateTime _lassPressedAt;

  ///使用提示
  Future<bool> usingTips(BuildContext context) async {
    //关卡等于0，此时不需要提示
    if (_customsPass == 0 || _isShowTutorial) {
      return false;
    }

    //防抖功能，防止用户快速点击
    if (_lassPressedAt != null && DateTime.now().difference(_lassPressedAt) < Duration(milliseconds: 500)) {
      return false;
    }
    _lassPressedAt = DateTime.now();

    //能否使用提示，当提示还剩一次时显示跳过。跳过不需要扣除道具。
    var isSkip;
    if (_hintCount == 1) {
      isSkip = true;
      FlutterUmplus.use(UmengFlag.skipItem, 1, 0);
    } else {
      isSkip = await Provider.of<GlobalModel>(context, listen: false).logic.reduceTipCount(1);
      if (isSkip && _hintCount == 3) {
        FlutterUmplus.use(UmengFlag.showRangeItem, 1, 1);
      } else if (isSkip && _hintCount == 2) {
        FlutterUmplus.use(UmengFlag.showAnswerItem, 1, 1);
      }
    }

    if (isSkip) {
      //表示可以使用tip提示
      return _hintSuccess(context);
    } else {
      //是否成功看完激励广告。
      var isReward = await showPromptDialog(context);
      if (isReward) {
        if (_hintCount == 3) {
          FlutterUmplus.use(UmengFlag.rewardRangeItem, 1, 0);
        } else if (_hintCount == 2) {
          FlutterUmplus.use(UmengFlag.rewardAnswerItem, 1, 0);
        }
        return _hintSuccess(context);
      }
    }

    return false;
  }

  /// 提示答案
  bool _hintSuccess(BuildContext context) {
    ///去掉奖励label的显示
    remoteConfigModel.cancel();

    _hintCount--;
    gameDrawAnswerModel.notifyListeners();

    //提示成功后，状态不应该标注为错误，并且应该取消当前这次识别
    _gameStatus = GameStatus.normal;
    paintBoardModel.cancelDetectImage();
    notifyListeners();

    //打点
    umengEvent(name: "game_using_tips_v4", label: "${_customsPass + 1}_${_gameProfile.umentTag}_${3 - _hintCount}");

    //提示机会已经用完，此时清除用户画板。
    if (_hintCount == 0) {
      onClear();

      //跳过下一关
      debugPrint("跳过下一关");
      successLevelDotEvent();
      GameHelper.saveCustomsPass(_customsPass + 1);
      nextLevel();
    }
    return true;
  }

  ///关卡失败时进行关卡统计
  void failLevelDotEvent() {
    if (!isGameStatusCorrect) {
      FlutterUmplus.failLevel(_gameProfile.umentTag);
    }
    remoteConfigModel.cancel();
  }

  void successLevelDotEvent() {
    FlutterUmplus.finishLevel(_gameProfile.umentTag);
  }

  String lightAnimationName() {
    if (_hintCount == 3) {
      return "static";
    } else if (_hintCount == 2) {
      return "light bulb";
    } else if (_hintCount == 1) {
      return "Switch";
    }
    return "";
  }

  _showTipTutorial() async {
    paintBoardModel.lock = true;
    _isShowTutorial = true;
    notifyListeners();
    var spUtil = await SpUtil.instance;
    if (_customsPass == 1 && !(spUtil.getBool(SharedPreferencesKeys.isShowTipTutorial) ?? false)) {
      _timer = Timer(Duration(milliseconds: 1000), () {
        showTutorial();
      });
    } else {
      paintBoardModel.lock = false;
      _isShowTutorial = false;
      notifyListeners();
    }
  }

  void showTutorial() {
    TutorialCoachMark(context, opacityShadow: 0.76, paddingFocus: 20, targets: [
      TargetFocus(
        keyTarget: hintKey,
        contents: [
          ContentTarget(child: GameTutorialStep1()),
        ],
      ),
      TargetFocus(
        keyTarget: hintKey,
        contents: [
          ContentTarget(child: GameTutorialStep2()),
          ContentTarget(child: GameTutorialStep2Light()),
        ],
      ),
      TargetFocus(
        keyTarget: hintKey,
        identify: -1,
        contents: [
          ContentTarget(child: GameTutorialStep2Light()),
        ],
      ),
    ], clickTarget: (target) {
      _hintSuccess(context);
    }, finish: () async {
      umengEvent(name: "show_tip_tutorial");
      var spUtil = await SpUtil.instance;
      spUtil.putBool(SharedPreferencesKeys.isShowTipTutorial, true);
      showAddLight();
    })
      ..show(overlayState: overlayKey.currentState);
  }

  void showAddLight() {
    OverlayEntry addLightOverlayEntry;

    addLightOverlayEntry = OverlayEntry(
      builder: (_) => Center(
        child: RewardLightAnimGroup(
          onUpdate: () {
            Provider.of<GlobalModel>(context, listen: false).logic.increaseTipCount(1, isUpdate: false);
          },
          onComplete: () {
            debugPrint("onComplete");
            addLightOverlayEntry?.remove();

            paintBoardModel.lock = false;
            _isShowTutorial = false;
            notifyListeners();
          },
        ),
      ),
    );

    Overlay.of(context).insert(addLightOverlayEntry);
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  ///是否通过所有关卡
  bool get _isAllPassCustoms => _customsPass >= gameProfileList.length - 1;

  ///游戏状态是否成功
  bool get isGameStatusCorrect => _gameStatus == GameStatus.correct;

  int get customsPass => _customsPass;

  GameProfileBean get gameProfile => _gameProfile;

  GameStatus get gameStatus => _gameStatus;

  set gameStatus(GameStatus status) {
    this._gameStatus = status;
    notifyListeners();
  }

  int get hintCount => _hintCount;

  bool get isShowTutorial => _isShowTutorial;
}
