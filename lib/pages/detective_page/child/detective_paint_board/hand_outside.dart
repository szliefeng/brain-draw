import 'package:bestBrain/r.dart';
import 'package:flutter/material.dart';

class HandOutside extends StatelessWidget {
  final Widget child;
  final Animation animation;
  final double scale;

  HandOutside({this.child, this.animation, this.scale = 0.66});

  @override
  Widget build(BuildContext context) {
    var opacity = animation?.value ?? 0;

    return Stack(
      children: <Widget>[
        if (opacity > 0)
          Opacity(
            opacity: opacity,
            child: _rightHand(),
          ),
        child,
        if (opacity > 0)
          Opacity(
            opacity: opacity,
            child: _leftHand(),
          ),
      ],
    );
  }

  Widget _rightHand() {
    return Align(
      alignment: Alignment(1, 0.5),
      child: Transform.translate(
        offset: Offset(57 / scale, 0),
        child: Image.asset(
          R.assetsImagesHandRight,
          width: 62.5 / scale,
        ),
      ),
    );
  }

  Widget _leftHand() {
    return Align(
      alignment: Alignment(-1, 0.5),
      child: Padding(
        padding: EdgeInsets.only(top: 30 / scale, bottom: 91 / scale),
        child: Transform.translate(
          offset: Offset(-52 / scale, 0),
          child: Image.asset(
            R.assetsImagesHandLeft,
            width: 99 / scale,
          ),
        ),
      ),
    );
  }
}
