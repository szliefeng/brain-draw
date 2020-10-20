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

    return SlideTransition(
      position: CurvedAnimation(parent: controller, curve: Curves.ease).drive(tween),
      child: child,
    );
  }
}
