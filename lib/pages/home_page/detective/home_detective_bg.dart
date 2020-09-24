import 'package:bestBrain/r.dart';
import 'package:flutter/material.dart';

class HomeDetectiveBg extends StatelessWidget {
  final Widget child;

  HomeDetectiveBg({this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 44),
      child: Container(
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage(R.assetsImagesHomeDetectiveBg), fit: BoxFit.cover),
        ),
        child: child,
      ),
    );
  }
}
