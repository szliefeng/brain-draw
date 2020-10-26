import 'dart:math';

import 'package:bestBrain/model/bean/people_svg_path.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/convert_tablet_size.dart';
import 'package:bestBrain/widgets/svg_people_image.dart';
import 'package:flutter/material.dart';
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
      imagePhotoWidget = Image.asset(image, width: convertTableWidth(context, 86));
    }

    return Stack(
      children: <Widget>[
        Positioned(
          top: convertTableWidth(context, 42),
          left: convertTableWidth(context, 22),
          child: Transform.rotate(
            angle: -pi / 15,
            child: Stack(
              children: <Widget>[
                Container(
                  width: convertTableWidth(context, 72),
                  height: convertTableWidth(context, 80),
                  color: HexColor('#D5D5D5'),
                  child: svgPhotoWidget,
                ),
              ],
            ),
          ),
        ),
        if (imagePhotoWidget != null)
          Positioned(
            top: convertTableWidth(context, 35),
            left: convertTableWidth(context, 15),
            child: imagePhotoWidget,
          ),
        if (showQuestionMark)
          Positioned(
            top: convertTableWidth(context, 34.5),
            left: convertTableWidth(context, 31.5),
            child: Image.asset(R.assetsImagesIcQuestionMark, width: convertTableWidth(context, 55)),
          ),
        Positioned(
          top: convertTableWidth(context, 27),
          left: convertTableWidth(context, 40),
          child: Image.asset(R.assetsImagesIcPaperClip, width: convertTableWidth(context, 17)),
        ),
      ],
    );
  }
}
