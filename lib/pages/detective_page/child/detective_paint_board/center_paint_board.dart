import 'package:bestBrain/r.dart';
import 'package:bestBrain/widgets/color_paint_board.dart';
import 'package:flutter/material.dart';

class CenterPaintBoard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: <Widget>[
          ClipRRect(
            borderRadius: BorderRadius.all(Radius.circular(30)),
            child: Container(
              color: Colors.white,
              child: Stack(
                fit: StackFit.expand,
                children: <Widget>[
                  FractionallySizedBox(
                    widthFactor: 0.8,
                    heightFactor: 0.8,
                    child: Image.asset(
                      R.assetsImagesPeopleMask,
                      fit: BoxFit.contain,
                    ),
                  ),
                  ColorPaintBoard(),
                ],
              ),
            ),
          ),
          IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(30)),
                border: Border.all(width: 2),
              ),
            ),
          ),
        ],
      ),
    );
  }
}