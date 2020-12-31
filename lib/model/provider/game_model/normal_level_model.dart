import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/model/provider/pet_rewarded_level_model.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/utils/game_helper.dart';
import 'package:bestBrain/utils/level_show_dialog_helper.dart';
import 'package:bestBrain/utils/random_level_list.dart';
import 'package:bestBrain/utils/special_buried_point_utils.dart';
import 'package:supercharged/supercharged.dart';

class NormalLevelModel {
  GameModel _model;

  bool isShowTutorial = false;

  NormalLevelModel(this._model);

  void loadGameProfile() {
    ///打点开启第一关
    LevelShowDialogHelper.level1TrackEvent(_model.customsPass);
    LevelShowDialogHelper.level5TrackEvent(_model.customsPass);
    //第一关
    LevelShowDialogHelper.firstShowTutorialDialog(_model.context, _model.customsPass, _model.timer);
    //显示提示引导教程，第二关
    LevelShowDialogHelper.showTipTutorial(_model, _model.timer);
    //奖励关卡送道具
    LevelShowDialogHelper.showRewardLevelListDialog(_model.context, _model.customsPass, _model.remoteConfigModel.rewardLevelList);
    LevelShowDialogHelper.showDefaultRewardDialog(_model.context, _model);
    Future.delayed(400.milliseconds, () {
      //配置特定关卡弹出的奖励label
      if (_model.hintCount == hintCountConfig) {
        _model.remoteConfigModel.configLevel(_model.context, _model.customsPass + 1);
      }
      LevelShowDialogHelper.showAnswerAreaDialog(_model.context, _model);
    });

    BuriedPointUtils.instance.gtStartPlay(_model.gameMode, _model.isContinue, _model.customsPass);
    analyticsEvent(name: 'level_start', map: {'level_name' : _model.umentTag});
  }

  void answerCorrect() async {
    _model.paintBoardModel.lock = true;
    _model.hintCount = hintCountConfig;
    _model.gameStatus = GameStatus.correct;

    _model.clearPaintBoard();
    _model.gameDrawAnswerModel.clearTitleExplain();
    _model.refresh();

    LevelShowDialogHelper.level10showRatingDialog(_model.customsPass);
    await _showNotification();

    GameHelper.saveCustomsPass(key: SharedPreferencesKeys.customsPass, pass: _model.customsPass);
    BuriedPointUtils.instance.gtEndPlay("完成", _model.gameMode, _model.isContinue, _model.customsPass);
    analyticsEvent(name: 'level_end', map: {'level_name': _model.umentTag, 'success' : 'success'});
    RandomLevelList.getInstance().addRecord(true, _model.isNewLevel);
  }

  void skipSuccess() async {
    //打点
    umengEvent(name: "game_skip_success", label: "${_model.customsPass + 1}_${_model.umentTag}_${3 - _model.hintCount}");

    await _showNotification();

    GameHelper.saveCustomsPass(key: SharedPreferencesKeys.customsPass, pass: _model.customsPass);
    BuriedPointUtils.instance.gtEndPlay("完成", _model.gameMode, _model.isContinue, _model.customsPass);
    analyticsEvent(name: 'level_end', map: {'level_name': _model.umentTag, 'success' : 'success'});
    RandomLevelList.getInstance().addRecord(true, _model.isNewLevel);

    nextLevel();
  }

  Future nextLevel() async {
    if (isAllPassCustoms) {
      PageConfig.instance.startGameCompletePage(_model.context, replace: true);
      return;
    }

    var isShow = await _model.petRewardedLevelModel.showRewardedDialog(_model.context, type: PetRewardedPopType.passLevel, replace: true);

    if(!isShow){
      //恢复默认配置，并且加载下一关的数据
      _model.hintCount = hintCountConfig;
      _model.gameStatus = GameStatus.normal;
      _model.clearPaintBoard();
      _model.paintBoardModel.lock = false;
      _model.multipleAnswerModel.clearMultipleAnswer();
      _model.loadGameProfile();
    }
  }

  ///是否通过所有关卡
  bool get isAllPassCustoms => _model.customsPass >= gameNormalList.length - 1;

  Future _showNotification() async {
    //过关时，刷新宠物等级
    if (await _model.petModel.logic.updateLevel(_model.customsPass + 1)) return;

    if(await _model.lockModeModel.logic.passLevel(_model.customsPass + 1, onNext: () => _refusedEnterStory())) return;

    //显示超过多少的标签
    if (await _model.gameLevelTitleModel.showMoreThanLabel(_model.customsPass)) return;
  }

  void _refusedEnterStory() {
    if(_model != null){
      _model.gameLevelTitleModel.resetHideLevelTitle(isRefresh: true);
    }
  }

  void dispose(){
    _model = null;
  }
}
