import 'package:bestBrain/r.dart';
import 'package:flutter/material.dart';
import 'package:native_color/native_color.dart';

class HomeBg extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return FractionallySizedBox(
      heightFactor: 0.14,
      child: Container(
        color: HexColor('#C6C6C6'),
        alignment: Alignment.topCenter,
        child: Image.asset(
          R.assetsImagesIcHomeBg,
          fit: BoxFit.fitWidth,
        ),
      ),
    );
  }
}
