import 'package:bestBrain/r.dart';
import 'package:flutter/material.dart';
import 'package:native_color/native_color.dart';

class HomeBg extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: HexColor('#C6C6C6'),
      height: MediaQuery.of(context).size.height * 0.14 + MediaQuery.of(context).padding.bottom,
      alignment: Alignment.topCenter,
      child: Image.asset(
        R.assetsImagesIcHomeBg,
        width: double.infinity,
        fit: BoxFit.fitWidth,
        alignment: Alignment.topCenter,
      ),
    );
  }
}
