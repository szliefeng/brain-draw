import 'dart:math';

import 'package:bestBrain/config/screen_config.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/game_model/game_help_model.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/model/provider/game_model/game_scene_switch_model.dart';
import 'package:bestBrain/model/provider/player_model.dart';
import 'package:bestBrain/pages/game_page/game_helper.dart';
import 'package:bestBrain/pages/game_page/game_hint_change_widget.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/feedback_util.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:bestBrain/widgets/flare_view.dart';
import 'package:flare_flutter/flare_actor.dart';
import 'package:flare_flutter/flare_controls.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:simple_animations/simple_animations.dart';
import 'package:tuple/tuple.dart';
import 'package:flutter_screenutil/size_extension.dart';
import 'package:supercharged/supercharged.dart';
import 'package:supercharged/supercharged.dart';

class GameDrawBottom extends StatelessWidget {
  @override
  Widget build(BuildContext context) {

    return Selector2<GameModel, GameSceneSwitchModel, Tuple3<bool, SwitchSceneStatus, bool>>(
      selector: (_, gameModel, model) => Tuple3(model.showErase, model.status, gameModel.isEraseMode),
      builder: (_, tuple, child) {
        final status = tuple.item2;

        if (status == SwitchSceneStatus.none) {
          return _NormalBottom(!tuple.item3);
        } else {
          return _AnimBottom(tuple.item1);
        }
      },
    );
  }
}

class _AnimBottom extends StatelessWidget {

  const _AnimBottom(this.showClear);

  final bool showClear;

  @override
  Widget build(BuildContext context) {
    final model = Provider.of<GameSceneSwitchModel>(context, listen: false);
    return Container(
      constraints: BoxConstraints(maxHeight: min(100.w, (MediaQuery.of(context).size.height / 7))),
      child: Stack(
        children: [
          Align(alignment: Alignment(-0.6, 0.0), child: Visibility(visible: showClear, child: _ClearWidget())),
          Selector<GameSceneSwitchModel, CustomAnimationControl>(
            selector: (_, model) => model.control,
            builder: (_, control, child) => CustomAnimation<Alignment>(
              tween: Tween(begin: Alignment(0.6, 0.0), end: Alignment.center),
              duration: 1.seconds,
              control: control,
              curve: Curves.easeIn,
              animationStatusListener: (status) {
                debugPrint('status --> $status');
                if (status == AnimationStatus.dismissed) {
                  model.startPetHandAnim();
                  model.endHintAnim();
                } else if (status == AnimationStatus.completed){
                  model.startShowEraseTip();
                }
              },
              builder: (_, child, value) => Align(alignment: value, child: child),
              child: _HintWidget(),
            ),
          ),
        ],
      ),
    );
  }
}


class _NormalBottom extends StatelessWidget {
  const _NormalBottom(this.showClear);

  final bool showClear;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(maxHeight: min(100.w, (MediaQuery.of(context).size.height / 7))),
      child: Stack(
        children: [
          Align(alignment: Alignment(-0.6, 0.0), child: Visibility(visible: showClear, child: _ClearWidget())),
          Align(
            alignment: showClear ? Alignment(0.6, 0.0) : Alignment.center,
            child: _HintWidget(),
          ),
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
      onTap: () {
        FeedbackUtil.click();
        Provider.of<GameModel>(context, listen: false).onBottomClear();
        _controls.play("xiangpica", mixSeconds: 0.0);
      },
      child: Container(
        width: 78.w,
        child: Column(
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
      ),
    );
  }
}

class _HintWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var model = Provider.of<GameModel>(context, listen: false);

    return GestureDetector(
      onTap: () async {
        FeedbackUtil.click();
        model.usingTips();
      },
      child: Selector<GameModel, Tuple3<int, bool, bool>>(
        selector: (context, model) => Tuple3(model.baseGame.hintCount, model.isEraseMode, model.eraseDrawImpl()?.isShowTip ?? false),
        builder: (context, tuple, child) {
          var hintCount = tuple.item1;
          if (tuple.item2) {
            hintCount = 3;

            return IgnorePointer(
              ignoring: tuple.item3,
              child: AnimatedOpacity(opacity: tuple.item3 ? 0.0 : 1.0, duration: 250.milliseconds, child: _HintCount(hintCount)));
          }

          return Opacity(
              opacity: model.customsPass == 0 && model.gameMode == normalMode ? 0.5 : 1.0,
              child: _HintCount(hintCount),
          );
        },
      ),
    );
  }
}

class _HintCount extends StatelessWidget {
  const _HintCount(this.hintCount);

  final int hintCount;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 78.w,
      child: Stack(
        children: [
          Column(
            children: [
              Expanded(
                flex: 1,
                child: AspectRatio(
                  aspectRatio: 1,
                  child: Stack(
                    children: [
                      //控制提示框的范围
                      Positioned(
                        key: GameHelpModel.hintKey,
                        top: 30.w,
                        bottom: 0,
                        left: 10.w,
                        right: 10.w,
                        child: Container(),
                      ),
                      FlareActor(
                        "assets/animations/light_bulb.flr",
                        fit: BoxFit.contain,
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
              Text(
                GameHelper.lightAnimationName(hintCount) == "Switch" ? S.of(context).skip : S.of(context).game_hint,
                style: TextStyle(fontSize: 16.sp, color: Colors.black, fontWeight: getFontWeight(context), fontFamily: getFamilyName(context)),
              )
            ],
          ),
          Transform.translate(
            offset: Offset(0.0, -30.w),
            child: Selector<GameModel, int>(
              builder: (_, count, child) => Visibility(
                visible: !(count == 0 || count == null),
                child: GameHintChangeWidget(
                  "-1",
                  width: 78.w,
                  control: CustomAnimationControl.PLAY_FROM_START,
                ),
              ),
              selector: (_, model) => model.baseDrawGame()?.hintRecordCount,
            ),
          ),
          Transform.translate(
            offset: Offset(0.0, -30.w),
            child: Selector<GameModel, int>(
              builder: (_, count, child) => Visibility(
                visible: !(count == 0 || count == null),
                child: GameHintChangeWidget(
                  "-1",
                  width: 78.w,
                  speed: 0.5,
                  control: CustomAnimationControl.PLAY_FROM_START,
                  onDismiss: () {
                    final model = Provider.of<GameModel>(context, listen: false);
                    model.eraseDrawImpl().isShowTip = true;
                  },
                ),
              ),
              selector: (_, model) => model.eraseDrawImpl()?.hintRecordCount,
            ),
          ),
        ],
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
          model1.light == 0 && (model2.customsPass != 0 || (model2.customsPass == 0 && model2.gameMode != normalMode)) && model2.hintCount != 1 && !model2.baseGame.gameHelpModel.isShowTutorial,
          builder: (context, isShow, child) => AnimatedOpacity(opacity: isShow ? 1.0 : 0.0, duration: Duration(milliseconds: 300), child: Image.asset(R.assetsImagesGameAddHint)),
        ),
      ),
    );
  }
}

class EraseSwitchTip extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector2<GameSceneSwitchModel, GameModel, bool>(
      selector: (_, model, gameModel) => model.status == SwitchSceneStatus.drawToErase && model.showEraseTip && !gameModel.baseGame.isCorrect,
      builder: (_, isShow, child) => Visibility(visible: isShow, child: child),
      child: Container(
        width: 332.w,
        height: 68.w,
        margin: EdgeInsets.only(bottom: 15.0.w + bottomAdHeight + 100.w),
        alignment: Alignment.center,
        decoration: BoxDecoration(image: DecorationImage(image: AssetImage(R.assetsImagesGameSwitchEraseTipBg))),
        child: Row(
          children: [
            SizedBox(width: 10.w),
            Image.asset(R.assetsImagesGameSwitchEraseTip, width: 63.w, height: 63.w),
            SizedBox(width: 10.w),
            Expanded(child: Text(
              'Use an eraser to erase the correct answer！',
              style: TextStyle(
                fontSize: 14.sp,
                color: Colors.black,
                fontWeight: FontWeight.bold
              ),
            )),
            SizedBox(width: 10.w),
          ],
        ),
      ),
    );
  }
}
