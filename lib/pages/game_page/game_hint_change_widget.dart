import 'package:bestBrain/widgets/stroke_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:simple_animations/simple_animations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

enum GameHintChangeTween { offset, opacity }

class GameHintChangeWidget extends StatelessWidget {
  GameHintChangeWidget(this.coin, {this.control = CustomAnimationControl.stop, this.speed = 1.0, this.onDismiss, this.width,  Key? key}) : super(key: key);

  final CustomAnimationControl control;

  final String coin;

  final double speed;

  final VoidCallback? onDismiss;

  final double? width;

  @override
  Widget build(BuildContext context) {
    final _tween = MultiTween<GameHintChangeTween>()
      ..add(GameHintChangeTween.opacity, Tween(begin: 0.0, end: 0.0), Duration(milliseconds: (600 * speed).floor()))
      ..add(GameHintChangeTween.opacity, Tween(begin: 0.0, end: 1.0), Duration(milliseconds: (700 * speed).floor()))
      ..add(GameHintChangeTween.opacity, Tween(begin: 1.0, end: 1.0), Duration(milliseconds: (800 * speed).floor()))
      ..add(GameHintChangeTween.opacity, Tween(begin: 1.0, end: 0.0), Duration(milliseconds: (400 * speed).floor()))
      ..add(GameHintChangeTween.offset, Tween(begin: Offset.zero, end: Offset(0, -10.w)), Duration(milliseconds: (600 * speed).floor()))
      ..add(GameHintChangeTween.offset, Tween(begin: Offset(0, -10.w), end: Offset(0, -35.w)),
          Duration(milliseconds: (1000 * speed).floor()));

    return CustomAnimation<MultiTweenValues<GameHintChangeTween>>(
            tween: _tween,
            control: control,
            duration: _tween.duration,
            builder: (context, child, value) => Opacity(
              opacity: value.get(GameHintChangeTween.opacity),
              child: Transform.translate(offset: value.get(GameHintChangeTween.offset), child: child),
            ),
            animationStatusListener: (state){
              if(state == AnimationStatus.dismissed || state == AnimationStatus.completed){
                onDismiss?.call();
              }
            },
            child: SafeArea(
              child: Container(
                width: width,
                alignment: Alignment.center,
                child: StrokeTextWidget(
                  text: "$coin",
                  fontSize: 22.sp,
                  fontFamily: "baloob",
                  firstColor: Colors.black,
                  secondColor: Colors.amberAccent,
                ),
              ),
            ),
          );
  }
}
