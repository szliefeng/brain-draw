import 'dart:math';

import 'package:bestBrain/model/bean/game_detective_bean.dart';
import 'package:bestBrain/model/bean/people_svg_path.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/widgets/svg_people_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:native_color/native_color.dart';

class DetectiveCardPhoto extends StatelessWidget {
  final PeopleSvgPath peopleSvgPath;
  final String image;

  DetectiveCardPhoto({this.peopleSvgPath, this.image});

  @override
  Widget build(BuildContext context) {
    Widget svgPhotoWidget;
    Widget imagePhotoWidget;
    bool showQuestionMark = true;

    if (peopleSvgPath != null) {
      showQuestionMark = false;
      svgPhotoWidget = SvgPeopleImage(
        peopleSvgPath.getNormalSvg(),
        fit: BoxFit.fitWidth,
        alignment: Alignment(0, -0.8),
      );
    } else {
      svgPhotoWidget = SizedBox.shrink();
    }

    if (image != null && image.isNotEmpty) {
      showQuestionMark = false;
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
        if (showQuestionMark)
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
