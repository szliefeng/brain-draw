import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class GameControlFullScreenWidget extends StatefulWidget {
  @override
  _GameControlFullScreenWidgetState createState() => _GameControlFullScreenWidgetState();
}

class _GameControlFullScreenWidgetState extends State<GameControlFullScreenWidget> {
  @override
  Widget build(BuildContext context) {
    return Selector<GameModel, bool>(
      selector: (context, model) => model.gameProfile.isScopeDetection,
      builder: (context, isScopeDetection, child) => Container(
        width: 100,
        height: 50,
        color: isScopeDetection ? Colors.amber : Colors.red,
      ),
    );
  }
}
