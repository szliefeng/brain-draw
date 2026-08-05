import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class StrokeTextWidget extends StatelessWidget {
  final String? text;

  final double? fontSize;

  final String fontFamily;

  final Color firstColor;

  final Color secondColor;

  final double strokeWidth;

  final FontWeight? fontWeight;

  StrokeTextWidget(
      {this.text,
      this.fontSize,
      this.fontFamily = "baloob",
      this.strokeWidth = 2,
      this.firstColor = Colors.black,
      this.fontWeight,
      this.secondColor = Colors.white});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: <Widget>[
        // Stroked text as border.
        Text(
          text!,
          textAlign: TextAlign.center,
          overflow: TextOverflow.visible,
          style: TextStyle(
            fontSize: fontSize,
            fontFamily: fontFamily,
            fontWeight: fontWeight,
            foreground: Paint()
              ..style = PaintingStyle.stroke
              ..strokeWidth = strokeWidth
              ..color = firstColor,
          ),
        ),
        // Solid text as fill.
        Text(
          text!,
          textAlign: TextAlign.center,
          overflow: TextOverflow.visible,
          style: TextStyle(
            fontSize: fontSize,
            fontFamily: fontFamily,
            fontWeight: fontWeight,
            color: secondColor,
          ),
        ),
      ],
    );
  }
}
