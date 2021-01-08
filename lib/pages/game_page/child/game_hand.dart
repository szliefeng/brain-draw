import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/pages/game_page/game_helper.dart';
import 'package:bestBrain/widgets/delay_show_box.dart';
import 'package:bestBrain/widgets/hand_tip_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class GameHand extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<GameModel, bool>(
      selector: (context, model) => model.customsPass < 3 && model.gameMode == normalMode && !model.baseGame.isCorrect && !model.baseDrawGame().paintBoardModel.isPainting && !model.baseGame.gameHelpModel.isShowTutorial,
      builder: (context, isShow, child) => SafeArea(child: _GameHandTip(isShow: isShow)),
    );
  }
}

class _GameHandTip extends StatelessWidget {

  const _GameHandTip({this.isShow = false});

  final bool isShow;

  @override
  Widget build(BuildContext context) {
    final alignment =_getAlignment(context.select<GameModel, int>((value) => value.customsPass));

    return IgnorePointer(
      child: Visibility(
        visible: isShow,
        child: SafeArea(
          child: AspectRatio(
            aspectRatio: GameHelper.materialWidth / GameHelper.materialHeight,
            child: Container(
              alignment: alignment,
              child: DelayShowBox(
                child: HandTipWidget(),
                delay: Duration(milliseconds: 300),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Alignment _getAlignment(int pass) {
    var alignment = Alignment.center;
    if (pass == 0) {
        alignment = Alignment(0.8, -0.09);
    } else if (pass == 1) {
      alignment = Alignment(0.8, -0.05);
    } else if (pass == 2) {
      alignment = Alignment(0.55, 0.15);
    }
    return alignment;
  }

}
