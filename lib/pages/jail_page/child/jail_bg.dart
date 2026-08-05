import 'package:bestBrain/r.dart';
import 'package:flutter/material.dart';

class JailBg extends StatelessWidget {
  final Widget? child;

  JailBg({this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(R.assetsImagesImgJailBg), fit: BoxFit.cover),
      ),
      child: child,
    );
  }
}
