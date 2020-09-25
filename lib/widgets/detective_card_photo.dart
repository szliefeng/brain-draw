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
    Widget svgPhotoWidget;
    Widget imagePhotoWidget;

    if (image == null || image.isEmpty) {
      svgPhotoWidget = SizedBox.shrink();
    } else if (image.endsWith('.svg')) {
      svgPhotoWidget = SvgPicture.asset(
        image,
        fit: BoxFit.fitWidth,
        alignment: Alignment(0, -0.8),
      );
    } else {
      svgPhotoWidget = SizedBox.shrink();
      imagePhotoWidget = Image.asset(image, width: 86);
    }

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
                  child: svgPhotoWidget,
                ),
              ],
            ),
          ),
        ),
        if (imagePhotoWidget != null)
          Positioned(
            top: 35,
            left: 15,
            child: imagePhotoWidget,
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
