import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/model/provider/game_pen_model.dart';
import 'package:bestBrain/pages/game_page/game_helper.dart';
import 'package:bestBrain/widgets/delay_show_box.dart';
import 'package:flare_flutter/flare_actor.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class GameHand extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector2<GameModel, GamePenModel, bool>(
      selector: (context, model, gamePenModel) =>
          (

              /// normalMode的关卡教程
              ([drawTutorialAddLevel, drawTutorialAddLevel + 1, drawTutorialAddLevel + 2].contains(model.customsPass) && model.gameMode == normalMode) ||

                  /// eraseMode的关卡教程
                  ([0].contains(model.customsPass) && model.gameMode == eraseMode)) &&
          !model.baseGame.isCorrect &&
          !gamePenModel.show &&
          !model.baseGame.gameHelpModel.isShowTutorial,
      builder: (context, isShow, child) => SafeArea(child: _GameHandTip(isShow: isShow)),
    );
  }
}

class _GameHandTip extends StatelessWidget {
  const _GameHandTip({this.isShow = false});

  final bool isShow;

  @override
  Widget build(BuildContext context) {
    var pass = context.select<GameModel, int>((value) => value.customsPass);
    final alignment = _getAlignment(pass);

    var width = pass == drawTutorialAddLevel + 1 ? 300.w : 200.w;
    var height = pass == drawTutorialAddLevel + 1 ? 300.w : 200.w;
    var animation = pass == drawTutorialAddLevel + 1 ? "1" : "Painting path";
    var offset = pass == drawTutorialAddLevel + 1 ? Offset(32.w, 0.0) : Offset.zero;

    // 擦的第一关 需要修改动画名 和 位置
    // if (pass == 0) {
    //   animation = '1';
    //   width = double.infinity;
    //   height = double.infinity;
    //   offset = Offset(0, -30.w);
    // }

    return IgnorePointer(
      child: Visibility(
        visible: isShow,
        child: SafeArea(
          child: AspectRatio(
            aspectRatio: GameHelper.materialWidth / GameHelper.materialHeight,
            child: Container(
              alignment: alignment,
              child: Transform.translate(
                offset: offset,
                child: DelayShowBox(
                  child: Container(
                    width: width,
                    height: height,
                    child: FlareActor(
                      getAnim(pass),
                      fit: BoxFit.contain,
                      alignment: Alignment.center,
                      animation: animation,
                      antialias: true,
                    ),
                  ),
                  delay: Duration(milliseconds: 300),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Alignment _getAlignment(int pass) {
    var alignment = Alignment.center;
    if (pass == drawTutorialAddLevel + 0) {
      alignment = Alignment(0.8, -0.5);
    } else if (pass == drawTutorialAddLevel + 1) {
      alignment = Alignment(1.0, -0.4);
    } else if (pass == drawTutorialAddLevel + 2) {
      alignment = Alignment(0.05, 0.15);
    }
    return alignment;
  }

  String getAnim(int pass) {
    var path = "";
    if (pass == drawTutorialAddLevel + 0) {
      path = "assets/animations/Painting_path.flr";
    } else if (pass == drawTutorialAddLevel + 1) {
      path = "assets/animations/line_path.flr";
    } else if (pass == drawTutorialAddLevel + 2) {
      path = "assets/animations/leaf_path.flr";
    } else if (pass == 0) {
      path = "assets/animations/tutorial_path_ruhua_beard.flr";
    }
    return path;
  }
}
