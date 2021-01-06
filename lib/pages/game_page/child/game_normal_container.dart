import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/pages/erase_page/erase_painter_model.dart';
import 'package:bestBrain/pages/game_page/game_material_view_widget.dart';
import 'package:bestBrain/utils/game_helper.dart';
import 'package:flutter/material.dart';

class GameNormalContainer extends StatelessWidget {
  final GameProfileBean gameProfileBean;
  final bool isGameStatusCorrect;
  final GameModel model;

  GameNormalContainer({@required this.gameProfileBean, @required this.isGameStatusCorrect,this.model, Key key}): super(key: key);

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: GameHelper.materialWidth / GameHelper.materialHeight,
      child: Container(
        alignment: Alignment.center,
        child: MaterialView(gameProfileBean, isGameStatusCorrect,model: model, key: model.gameEffectKey),
      ),
    );
  }
}
