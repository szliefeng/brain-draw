import 'package:bestBrain/r.dart';
import 'package:flutter/material.dart';

class InternalAdBg extends StatelessWidget {
  final Widget? child;

  InternalAdBg({this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(R.assetsImagesIcInternalAdBg), fit: BoxFit.cover),
      ),
      child: child,
    );
  }
}
