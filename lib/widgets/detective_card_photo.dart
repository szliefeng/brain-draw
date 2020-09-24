import 'dart:math';

import 'package:bestBrain/r.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:native_color/native_color.dart';

class DetectiveCardPhoto extends StatelessWidget {
  final String image;

  DetectiveCardPhoto({this.image});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: <Widget>[
        Positioned(
          top: 42,
          left: 22,
          child: Transform.rotate(
            angle: -pi / 15,
            child: Stack(
              children: <Widget>[
                Container(
                  width: 72,
                  height: 80,
                  color: HexColor('#D5D5D5'),
                  child: image == null || image.isEmpty
                      ? SizedBox.shrink()
                      : SvgPicture.asset(
                          image,
                          fit: BoxFit.fitWidth,
                          alignment: Alignment(0, -0.8),
                        ),
                ),
              ],
            ),
          ),
        ),
        if (image == null || image.isEmpty)
          Positioned(
            top: 34.5,
            left: 31.5,
            child: Image.asset(R.assetsImagesIcQuestionMark, width: 55),
          ),
        Positioned(
          top: 27,
          left: 40,
          child: Image.asset(R.assetsImagesIcPaperClip, width: 17),
        ),
      ],
    );
  }
}
