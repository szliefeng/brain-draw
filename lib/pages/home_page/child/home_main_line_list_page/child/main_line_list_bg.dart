import 'package:bestBrain/r.dart';
import 'package:flutter/material.dart';

class MainLineListBg extends StatelessWidget {
  final Widget? child;

  MainLineListBg({this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(R.assetsImagesSignInBg), fit: BoxFit.cover),
      ),
      child: child,
    );
  }
}
