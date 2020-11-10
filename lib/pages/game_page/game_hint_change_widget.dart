import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/widgets/stroke_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:simple_animations/simple_animations.dart';
import 'package:flutter_screenutil/size_extension.dart';

enum GameHintChangeTween { offset, opacity }

class GameHintChangeWidget extends StatefulWidget {
  @override
  _GameHintChangeWidgetState createState() => _GameHintChangeWidgetState();
}

class _GameHintChangeWidgetState extends State<GameHintChangeWidget> {
  final _tween = MultiTween<GameHintChangeTween>();
  CustomAnimationControl _control = CustomAnimationControl.STOP;

  @override
  void initState() {
    super.initState();
    _tween.add(GameHintChangeTween.opacity, Tween(begin: 0.0, end: 0.0), Duration(milliseconds: 600));
    _tween.add(GameHintChangeTween.opacity, Tween(begin: 0.0, end: 1.0), Duration(milliseconds: 700));
    _tween.add(GameHintChangeTween.opacity, Tween(begin: 1.0, end: 1.0), Duration(milliseconds: 800));
    _tween.add(GameHintChangeTween.opacity, Tween(begin: 1.0, end: 0.0), Duration(milliseconds: 400));
    _tween.add(GameHintChangeTween.offset, Tween(begin: Offset.zero, end: Offset(0, -10.w)), Duration(milliseconds: 600));
    _tween.add(
        GameHintChangeTween.offset, Tween(begin: Offset(0, -10.w), end: Offset(0, -35.w)), Duration(milliseconds: 1000));
  }

  @override
  Widget build(BuildContext context) {
    _control = CustomAnimationControl.PLAY_FROM_START;

    return Selector<GameModel, String>(selector: (context, model) => model.gameDrawTipModel.tipChangeStr,
    builder: (context, tipChangeStr, child) => CustomAnimation<MultiTweenValues<GameHintChangeTween>>(
      tween: _tween,
      control: _control,
      duration: _tween.duration,
      builder: (context, child, value) => Opacity(
        opacity: value.get(GameHintChangeTween.opacity),
        child: Transform.translate(offset: value.get(GameHintChangeTween.offset), child: child),
      ),
      child: SafeArea(
        child: Container(
          width: 79.w,
          alignment: Alignment.center,
          child: StrokeTextWidget(
            text: tipChangeStr,
            fontSize: 22.sp,
            fontFamily: "baloob",
            firstColor: Colors.black,
            secondColor: Colors.amberAccent,
          ),
        ),
      ),
    ));
  }
}
