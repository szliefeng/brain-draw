import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_unity/flutter_unity.dart';
import 'package:provider/provider.dart';

class GameUnityContainer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var model = Provider.of<GameModel>(context, listen: false).ballsLevelModel;

    return Selector<GameModel, bool>(
      builder: (_, show, child) => Opacity(
        opacity: show ? 1.0 : 0,
        child: UnityView(
          onCreated: model.unityHelper.onCreate,
          onMessage: model.unityHelper.onMessage,
        ),
      ),
      selector: (_, model) => model.ballsLevelModel.show,
    );
  }
}
