import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class GameCorrectAnswer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<GameModel, bool>(
        builder: (_, isShow, child) => isShow ? _GameCorrect() : SizedBox.shrink(),
        selector: (_, model) => model.gameStatus == GameStatus.correct);
  }
}

class _GameCorrect extends StatefulWidget {
  @override
  __GameCorrectState createState() => __GameCorrectState();
}

class __GameCorrectState extends State<_GameCorrect> {

  var _rect = RectScope.zero;

  var _model;

  @override
  void initState() {
    super.initState();
    _model = Provider.of<GameModel>(context, listen: false);

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      setState(() {
        _rect = _model.conversionRect(_model.gameProfile.answerRectScope.rectScope);
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: _model.gameProfile.answerRectScope.isShow,
      child: Container(
        margin: EdgeInsets.only(left: _rect.left, top: _rect.top),
        width: _rect.width,
        height: _rect.height,
        color: Colors.red,
      ),
    );
  }
}
