import 'dart:math';

import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/game_model/game_draw_tip_model.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/model/provider/player_model.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/feedback_util.dart';
import 'package:bestBrain/utils/game_helper.dart';
import 'package:bestBrain/utils/level_show_dialog_helper.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:bestBrain/widgets/flare_view.dart';
import 'package:flare_flutter/flare_actor.dart';
import 'package:flare_flutter/flare_controls.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:simple_animations/simple_animations.dart';
import 'package:tuple/tuple.dart';
import 'package:flutter_screenutil/size_extension.dart';

class GameToolBottom extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(maxHeight: min(100.w, (MediaQuery.of(context).size.height / 7))),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _ClearWidget(),
          _HintWidget(),
        ],
      ),
    );
  }
}


class _ClearWidget extends StatefulWidget {
  @override
  _ClearWidgetState createState() => _ClearWidgetState();
}

class _ClearWidgetState extends State<_ClearWidget> {
  FlareControls _controls;

  @override
  void initState() {
    super.initState();
    _controls = FlareControls();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        FeedbackUtil.click();
        Provider.of<GameModel>(context, listen: false).onBottomClear(context, _controls);
        _controls.play("xiangpica", mixSeconds: 0.0);
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Expanded(
            flex: 1,
            child: AspectRatio(
              aspectRatio: 1,
              child: FlareView(
                "assets/animations/xiangpica.flr",
                controls: _controls,
              ),
            ),
          ),
          Text(
            S.of(context).game_clear,
            style: TextStyle(fontSize: 16.sp, color: Colors.black, fontWeight: getFontWeight(context), fontFamily: getFamilyName(context)),
          )
        ],
      ),
    );
  }
}

enum HintTween { offset }

class _HintWidget extends StatefulWidget {
  @override
  _HintWidgetState createState() => _HintWidgetState();
}

class _HintWidgetState extends State<_HintWidget> {
  FlareControls _controls;

  final _tween = MultiTween<HintTween>();

  CustomAnimationControl control = CustomAnimationControl.STOP;

  @override
  void initState() {
    super.initState();
    _controls = FlareControls();

    var left = Offset(-5.w, 0);
    var right = Offset(5.w, 0);
    var offsetDuration = const Duration(milliseconds: 20);

    _tween.add(HintTween.offset, Tween(begin: Offset.zero, end: left), offsetDuration);
    for (int i = 0; i < 6; i++) {
      _tween.add(HintTween.offset, Tween(begin: left, end: right), offsetDuration);
      _tween.add(HintTween.offset, Tween(begin: right, end: left), offsetDuration);
    }
    _tween.add(HintTween.offset, Tween(begin: left, end: right), offsetDuration);
    _tween.add(HintTween.offset, Tween(begin: right, end: Offset.zero), offsetDuration);
    _tween.add(HintTween.offset, Tween(begin: Offset.zero, end: Offset.zero), Duration(milliseconds: 1000));
  }

  @override
  Widget build(BuildContext context) {
    var model = Provider.of<GameModel>(context, listen: false);
    var tipModel = Provider.of<GameDrawTipModel>(context, listen: false);
    //表示当前状态为错误状态，且关卡不等于第一关，且不为跳过按钮时，且当前画笔次数大于规定的画笔次数，此时可以摇动提示用户错误。
    if (model.baseDraw?.gameStatus == GameStatus.error &&
        (model.customsPass != 0 || (model.customsPass == 0 && model.gameMode == storyMode)) &&
        model.hintCount != 1 &&
        (tipModel.drawStrokeNum >= fewStrokesBeganToWobble || tipModel.isNoOperation)) {
      control = CustomAnimationControl.LOOP;
    } else {
      control = CustomAnimationControl.STOP;
    }
    return GestureDetector(
      onTap: () async {
        FeedbackUtil.click();
        await model.usingTips(context);
      },
      child: Selector<GameModel, int>(
        selector: (context, model) => model.baseDraw.hintCount,
        builder: (context, hintCount, child) => Opacity(
          opacity: model.customsPass == 0 && model.gameMode == normalMode ? 0.5 : 1.0,
          child: Stack(
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Expanded(
                    flex: 1,
                    child: AspectRatio(
                      aspectRatio: 1,
                      child: CustomAnimation<MultiTweenValues<HintTween>>(
                        control: control,
                        duration: _tween.duration,
                        tween: _tween,
                        builder: (context, child, value) => Transform.translate(
                          offset: value.get(HintTween.offset),
                          child: child,
                        ),
                        child: Stack(
                          children: [
                            //控制提示框的范围
                            Positioned(
                              key: LevelShowDialogHelper.hintKey,
                              top: 30.w,
                              bottom: 0,
                              left: 10.w,
                              right: 10.w,
                              child: Container(),
                            ),
                            FlareActor(
                              "assets/animations/light_bulb.flr",
                              fit: BoxFit.contain,
                              controller: _controls,
                              animation: GameHelper.lightAnimationName(hintCount),
                              antialias: false,
                            ),
                            Positioned.fill(
                              child: _GameBottomAddHint(),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Text(
                      GameHelper.lightAnimationName(hintCount) == "Switch" ? S.of(context).skip : S.of(context).game_hint,
                    style: TextStyle(fontSize: 16.sp, color: Colors.black, fontWeight: getFontWeight(context), fontFamily: getFamilyName(context)),
                  )
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GameBottomAddHint extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment(0.65, -0.5),
      child: FractionallySizedBox(
        widthFactor: 0.35,
        heightFactor: 0.35,
        child: Selector2<PlayerModel, GameModel, bool>(
          selector: (context, model1, model2) =>
          model1.light == 0 && (model2.customsPass != 0 || (model2.customsPass == 0 && model2.gameMode != normalMode)) && model2.hintCount != 1 && !(model2.normalDraw()?.isShowTutorial ?? false),
          builder: (context, isShow, child) => AnimatedOpacity(opacity: isShow ? 1.0 : 0.0, duration: Duration(milliseconds: 300), child: Image.asset(R.assetsImagesGameAddHint)),
        ),
      ),
    );
  }
}