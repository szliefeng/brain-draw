import 'package:bestBrain/model/provider/home_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomePetChangeAnim extends StatelessWidget {
  final Tween<Offset> tween;
  final Widget child;

  HomePetChangeAnim({@required this.tween, @required this.child});

  @override
  Widget build(BuildContext context) {
    var controller = Provider.of<HomeModel>(context, listen: false).petEditController;

    return AnimatedBuilder(
      animation: controller,
      builder: (_, child) {
        if(tween.begin == Offset.zero && controller.isCompleted){
          return SizedBox.shrink();
        }else if(tween.end == Offset.zero && controller.isDismissed){
          return SizedBox.shrink();
        }

        return SlideTransition(
          position: CurvedAnimation(parent: controller, curve: Curves.ease).drive(tween),
          child: child,
        );
      },
      child: child,
    );

    return SlideTransition(
      position: CurvedAnimation(parent: controller, curve: Curves.ease).drive(tween),
      child: child,
    );
  }
}
