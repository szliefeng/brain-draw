import 'dart:math';

import 'package:bestBrain/model/bean/people_svg_path.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/tablet_size_extension.dart';
import 'package:bestBrain/widgets/svg_people_image.dart';
import 'package:flutter/material.dart';
import 'package:bestBrain/utils/hex_color.dart';

class DetectiveCardPhoto extends StatelessWidget {
  final PeopleSvgPath? peopleSvgPath;
  final String? image;

  DetectiveCardPhoto({this.peopleSvgPath, this.image});

  @override
  Widget build(BuildContext context) {
    Widget svgPhotoWidget = const SizedBox.shrink();
    Widget imagePhotoWidget = const SizedBox.shrink();
    bool showQuestionMark = true;

    if (peopleSvgPath != null) {
      showQuestionMark = false;
      svgPhotoWidget = SvgPeopleImage(
        peopleSvgPath!.getNormalSvg(),
        fit: BoxFit.fitWidth,
        alignment: Alignment(0, -0.8),
      );
    } else {
      svgPhotoWidget = SizedBox.shrink();
    }

    if (image != null && image!.isNotEmpty) {
      showQuestionMark = false;
      imagePhotoWidget = Image.asset(image!, width: 86.tws_1_5);
    }

    return Stack(
      children: <Widget>[
        Positioned(
          top: 42.tws_1_5,
          left: 22.tws_1_5,
          child: Transform.rotate(
            angle: -pi / 15,
            child: Stack(
              children: <Widget>[
                Container(
                  width: 72.tws_1_5,
                  height: 80.tws_1_5,
                  color: HexColor('#D5D5D5'),
                  child: svgPhotoWidget,
                ),
              ],
            ),
          ),
        ),
        if (imagePhotoWidget != null)
          Positioned(
            top: 35.tws_1_5,
            left: 15.tws_1_5,
            child: imagePhotoWidget,
          ),
        if (showQuestionMark)
          Positioned(
            top: 34.5.tws_1_5,
            left: 31.5.tws_1_5,
            child: Image.asset(R.assetsImagesIcQuestionMark, width: 55.tws_1_5),
          ),
        Positioned(
          top: 27.tws_1_5,
          left: 40.tws_1_5,
          child: Image.asset(R.assetsImagesIcPaperClip, width: 17.tws_1_5),
        ),
      ],
    );
  }
}
