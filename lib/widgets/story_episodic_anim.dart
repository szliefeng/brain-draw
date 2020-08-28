import 'package:flutter/material.dart';
import 'package:simple_animations/simple_animations.dart';

class StoryEpisodicAnim extends StatefulWidget {
  StoryEpisodicAnim();

  @override
  _StoryEpisodicAnimState createState() => _StoryEpisodicAnimState();
}

class _StoryEpisodicAnimState extends State<StoryEpisodicAnim> with AnimationMixin {
  Animation<double> opacityAnimation;
  CurvedAnimation _curvedAnimation;

  @override
  void initState() {
    super.initState();
    _curvedAnimation = CurvedAnimation(parent: controller, curve: Curves.easeInOut, reverseCurve: Curves.easeIn);

    opacityAnimation = Tween(begin: 0.0, end: 1.0).animate(_curvedAnimation);

    controller.play(duration: Duration(seconds: 2));

    controller.addStatusListener((status) {
      if(status == AnimationStatus.completed){
        controller.playReverse(duration: Duration(seconds: 2));
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black.withOpacity(opacityAnimation.value),
    );
  }
}
