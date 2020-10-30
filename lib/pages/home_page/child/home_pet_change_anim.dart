import 'package:bestBrain/model/provider/home_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomePetSlideAnim extends StatelessWidget {
  final Tween<Offset> tween;
  final Widget child;

  HomePetSlideAnim({@required this.tween, @required this.child});

  @override
  Widget build(BuildContext context) {
    var controller = Provider.of<HomeModel>(context, listen: false).petEditController;

    return AnimatedBuilder(
      animation: controller,
      builder: (_, child) {
        if (tween.begin == Offset.zero && controller.isCompleted) {
          return SizedBox.shrink();
        } else if (tween.end == Offset.zero && controller.isDismissed) {
          return SizedBox.shrink();
        }

        return SlideTransition(
          position: CurvedAnimation(parent: controller, curve: Curves.ease, reverseCurve: Curves.easeInCubic).drive(tween),
          child: child,
        );
      },
      child: child,
    );
  }
}

class HomePetScaleAnim extends StatelessWidget {
  final Tween<double> tween;
  final Alignment alignment;
  final Widget child;

  HomePetScaleAnim({@required this.tween, this.alignment = Alignment.center, @required this.child});

  @override
  Widget build(BuildContext context) {
    var controller = Provider.of<HomeModel>(context, listen: false).petEditController;

    return ScaleTransition(
      scale: CurvedAnimation(parent: controller, curve: Curves.ease, reverseCurve: Curves.easeInCubic).drive(tween),
      alignment: alignment,
      child: child,
    );
  }
}
