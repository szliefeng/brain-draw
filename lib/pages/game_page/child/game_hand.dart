import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/pages/game_page/game_helper.dart';
import 'package:bestBrain/widgets/delay_show_box.dart';
import 'package:flare_flutter/flare_actor.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/size_extension.dart';
import 'package:bestBrain/model/provider/game_model/paint_board_model.dart';

class GameHand extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector2<GameModel, PaintBoardModel, bool>(
      selector: (context, model, painModel) => [drawTutorialAddLevel, drawTutorialAddLevel + 1, drawTutorialAddLevel + 2].contains(model.customsPass)
          && model.gameMode == normalMode && !model.baseGame.isCorrect && !painModel.isPainting && !model.baseGame.gameHelpModel.isShowTutorial,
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
    final alignment =_getAlignment(pass);

    return IgnorePointer(
      child: Visibility(
        visible: isShow,
        child: SafeArea(
          child: AspectRatio(
            aspectRatio: GameHelper.materialWidth / GameHelper.materialHeight,
            child: Container(
              alignment: alignment,
              child: Transform.translate(
                offset: pass == drawTutorialAddLevel + 1 ? Offset(32.w, 0.0) : Offset.zero,
                child: DelayShowBox(
                  child: Container(
                    width: pass == drawTutorialAddLevel + 1 ? 300.w : 200.w,
                    height: pass == drawTutorialAddLevel + 1 ? 300.w : 200.w,
                    child: FlareActor(
                      getAnim(pass),
                      fit: BoxFit.contain,
                      alignment: Alignment.center,
                      animation: pass == drawTutorialAddLevel + 1 ? "1" : "Painting path",
                      antialias: false,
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

  String getAnim(int pass){
    var path = "";
    if (pass == drawTutorialAddLevel + 0) {
      path = "assets/animations/Painting_path.flr";
    } else if (pass == drawTutorialAddLevel + 1) {
      path = "assets/animations/line_path.flr";
    } else if (pass == drawTutorialAddLevel + 2) {
      path = "assets/animations/leaf_path.flr";
    }
    return path;
  }

}
