import 'package:bestBrain/model/provider/game_model/game_draw_tip_model.dart';
import 'package:bestBrain/widgets/stroke_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:simple_animations/simple_animations.dart';

enum GameHintChangeTween { offset, opacity }

class GameHintChangeWidget extends StatefulWidget {
  @override
  _GameHintChangeWidgetState createState() => _GameHintChangeWidgetState();
}

class _GameHintChangeWidgetState extends State<GameHintChangeWidget> {
  final _tween = MultiTween<GameHintChangeTween>();

  @override
  void initState() {
    super.initState();
    _tween.add(GameHintChangeTween.opacity, Tween(begin: 0.0, end: 0.0), Duration(milliseconds: 600));
    _tween.add(GameHintChangeTween.opacity, Tween(begin: 0.0, end: 1.0), Duration(milliseconds: 700));
    _tween.add(GameHintChangeTween.opacity, Tween(begin: 1.0, end: 1.0), Duration(milliseconds: 800));
    _tween.add(GameHintChangeTween.opacity, Tween(begin: 1.0, end: 0.0), Duration(milliseconds: 400));
    _tween.add(GameHintChangeTween.offset, Tween(begin: Offset.zero, end: Offset(0, -10)), Duration(milliseconds: 600));
    _tween.add(
        GameHintChangeTween.offset, Tween(begin: Offset(0, -10), end: Offset(0, -35)), Duration(milliseconds: 1000));
  }

  @override
  Widget build(BuildContext context) {
    var model = Provider.of<GameDrawTipModel>(context);
    return CustomAnimation<MultiTweenValues<GameHintChangeTween>>(
      tween: _tween,
      control: model.coinReduceControl,
      duration: _tween.duration,
      builder: (context, child, value) => Opacity(
        opacity: value.get(GameHintChangeTween.opacity),
        child: Transform.translate(offset: value.get(GameHintChangeTween.offset), child: child),
      ),
      child: SafeArea(
        child: Container(
          width: 79,
          alignment: Alignment.center,
          child: StrokeTextWidget(
            text: "-100",
            fontSize: 22,
            fontFamily: "baloob",
            firstColor: Colors.black,
            secondColor: Colors.amberAccent,
          ),
        ),
      ),
    );
  }
}
