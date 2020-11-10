import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/widgets/stroke_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:simple_animations/simple_animations.dart';

enum GameHintChangeTween { offset, opacity }

class GameHintChangeWidget extends StatelessWidget {
  final _tween = MultiTween<GameHintChangeTween>()
    ..add(GameHintChangeTween.opacity, Tween(begin: 0.0, end: 0.0), Duration(milliseconds: 600))
    ..add(GameHintChangeTween.opacity, Tween(begin: 0.0, end: 1.0), Duration(milliseconds: 700))
    ..add(GameHintChangeTween.opacity, Tween(begin: 1.0, end: 1.0), Duration(milliseconds: 800))
    ..add(GameHintChangeTween.opacity, Tween(begin: 1.0, end: 0.0), Duration(milliseconds: 400))
    ..add(GameHintChangeTween.offset, Tween(begin: Offset.zero, end: Offset(0, -10)), Duration(milliseconds: 600))
    ..add(GameHintChangeTween.offset, Tween(begin: Offset(0, -10), end: Offset(0, -35)), Duration(milliseconds: 1000));

  @override
  Widget build(BuildContext context) {
    var model = Provider.of<GameModel>(context,listen: false);
    return Selector<GameModel, int>(
      builder: (_, hintCount, child) => hintCount == 3 || (model.customsPass == 1 && model.gameMode == normalMode)
          ? SizedBox.shrink()
          : CustomAnimation<MultiTweenValues<GameHintChangeTween>>(
              tween: _tween,
              control: CustomAnimationControl.PLAY_FROM_START,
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
            ),
      selector: (_, model) => model.hintCount,
    );
  }
}
