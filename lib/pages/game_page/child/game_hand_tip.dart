import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/utils/game_helper.dart';
import 'package:bestBrain/widgets/delay_show_box.dart';
import 'package:bestBrain/widgets/hand_tip_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class GameHandTip extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<GameModel, bool>(
      selector: (context, model) => model.customsPass == 0 && model.gameMode == normalMode && !model.isGameStatusCorrect,
      builder: (context, isShow, child) => _GameHandTip(isShow: isShow),
    );
  }
}

class _GameHandTip extends StatelessWidget {

  const _GameHandTip({this.isShow = false});

  final bool isShow;

  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: isShow,
      child: SafeArea(
        child: AspectRatio(
          aspectRatio: GameHelper.materialWidth / GameHelper.materialHeight,
          child: Container(
            alignment: Alignment(0.8, 0.0),
            child: DelayShowBox(
              child: HandTipWidget(),
              delay: Duration(milliseconds: 300),
            ),
          ),
        ),
      ),
    );
  }
}
