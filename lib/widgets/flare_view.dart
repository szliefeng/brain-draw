import 'package:flare_flutter/flare_actor.dart';
import 'package:flare_flutter/flare_controls.dart';
import 'package:flutter/material.dart';

typedef FlareOnClick = bool Function();

class FlareView extends StatefulWidget {
  final String assetName;

  final String nextPlayAnimationName;

  final FlareControls controls;

  FlareView(this.assetName, {this.nextPlayAnimationName,this.controls})
      : assert(assetName != null);

  @override
  _FlareViewState createState() => _FlareViewState();
}

class _FlareViewState extends State<FlareView> {

  @override
  Widget build(BuildContext context) {
    debugPrint("AnimationName --> ${widget.nextPlayAnimationName}");
    return FlareActor(
      widget.assetName,
      alignment: Alignment.center,
      fit: BoxFit.contain,
      controller: widget.controls,
      animation: widget.nextPlayAnimationName,
    );
  }
}
