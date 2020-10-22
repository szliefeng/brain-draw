import 'package:bestBrain/r.dart';
import 'package:flutter/material.dart';

class HomeBallBg extends StatelessWidget {
  final Widget child;

  HomeBallBg({this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(R.assetsImagesHomeBallBg), repeat: ImageRepeat.repeat),
      ),
      child: child,
    );
  }
}
