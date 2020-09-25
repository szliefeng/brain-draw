import 'dart:ui';

import 'package:bestBrain/model/provider/jail_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_device_type/flutter_device_type.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

class JailPeople extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 125,
        height: 330,
        margin: EdgeInsets.only(bottom: 10),
        alignment: Alignment.bottomCenter,
        child: Transform.scale(
          scale: 1.4,
          alignment: Alignment.bottomCenter,
          child: _People(),
        ),
      ),
    );
  }
}

class _People extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var model = Provider.of<JailModel>(context, listen: false);

    return Transform.translate(
      offset: Offset(-6, 0),
      child: Hero(
        tag: model.tag,
        child: SvgPicture.asset(
          model.peopleSvgPath,
          width: 125,
          alignment: Alignment.bottomCenter,
          fit: BoxFit.fitWidth,
        ),
      ),
    );
  }
}
