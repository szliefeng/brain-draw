import 'dart:typed_data';

import 'package:flare_flutter/flare_actor.dart';
import 'package:flare_flutter/flare_controls.dart';
import 'package:flutter/material.dart';

typedef FlareOnClick = bool Function();

class FlareView extends StatefulWidget {
  final String assetName;

  final String animationName;

  final FlareOnClick onclick;

  FlareView(this.assetName, this.animationName, {this.onclick});

  @override
  _FlareViewState createState() => _FlareViewState();
}

class _FlareViewState extends State<FlareView> {
  FlareControls _controls;

  @override
  void initState() {
    super.initState();
    _controls = FlareControls();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (widget.onclick != null) {
          var bool = widget.onclick();
          if (!bool) {
            return;
          }
        }
        _controls.play(widget.animationName, mixSeconds: 0);
      },
      child: FlareActor(
        widget.assetName,
        alignment: Alignment.center,
        fit: BoxFit.contain,
        controller: _controls,
      ),
    );
  }
}
