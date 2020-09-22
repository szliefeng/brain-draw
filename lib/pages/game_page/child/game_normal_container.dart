import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/pages/game_page/game_material_view_widget.dart';
import 'package:bestBrain/utils/game_helper.dart';
import 'package:bestBrain/widgets/delay_show_box.dart';
import 'package:bestBrain/widgets/hand_tip_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class GameNormalContainer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: GameHelper.materialWidth / GameHelper.materialHeight,
      child: Stack(
        children: [
          Positioned.fill(
            child: GameMaterialViewWidget(),
          ),
          Align(
            alignment: Alignment(0.8, 0.0),
            child: Selector<GameModel, bool>(
              selector: (context, model) => model.customsPass == 0 && model.gameMode == normalMode && !model.isGameStatusCorrect,
              builder: (context, isShow, child) => isShow
                  ? DelayShowBox(
                      child: HandTipWidget(),
                      delay: Duration(milliseconds: 500),
                    )
                  : SizedBox.shrink(),
            ),
          ),
        ],
      ),
    );
  }
}
