import 'package:flutter/material.dart';

class StrokeTextWidget extends StatelessWidget {
  final String text;

  final double fontSize;

  final String fontFamily;

  final Color firstColor;

  final Color secondColor;

  final double strokeWidth;

  StrokeTextWidget(
      {this.text,
      this.fontSize,
      this.fontFamily = "baloob",
      this.strokeWidth = 2,
      this.firstColor = Colors.black,
      this.secondColor = Colors.white});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: <Widget>[
        // Stroked text as border.
        Text(
          text,
          style: TextStyle(
            fontSize: fontSize,
            fontFamily: fontFamily,
            foreground: Paint()
              ..style = PaintingStyle.stroke
              ..strokeWidth = strokeWidth
              ..color = firstColor,
          ),
        ),
        // Solid text as fill.
        Text(
          text,
          style: TextStyle(
            fontSize: fontSize,
            fontFamily: fontFamily,
            color: secondColor,
          ),
        ),
      ],
    );
  }
}
