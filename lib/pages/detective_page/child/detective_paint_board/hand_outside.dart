import 'package:bestBrain/r.dart';
import 'package:flutter/material.dart';

class HandOutside extends StatelessWidget {
  final Widget? child;
  final Animation? animation;
  final double scale;

  HandOutside({this.child, this.animation, this.scale = 0.76});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: <Widget>[
        if (child != null) child!,
        Opacity(
          opacity: animation?.value ?? 0,
          child: _leftHand(),
        ),
      ],
    );
  }

  Widget _leftHand() {
    return Align(
      alignment: Alignment(-1, 0.5),
      child: Padding(
        padding: EdgeInsets.only(top: 0 / scale, bottom: 80 / scale),
        child: Transform.translate(
          offset: Offset(-55 / scale, 0),
          child: Image.asset(
            R.assetsImagesHandLeft,
            width: 110 / scale,
          ),
        ),
      ),
    );
  }
}
