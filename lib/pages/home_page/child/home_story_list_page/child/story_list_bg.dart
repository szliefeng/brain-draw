import 'package:bestBrain/r.dart';
import 'package:flutter/material.dart';

class StoryListBg extends StatelessWidget {
  final Widget? child;

  StoryListBg({this.child});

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
