import 'dart:ui';

import 'package:bestBrain/model/provider/jail_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_device_type/flutter_device_type.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

class JailPeople extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var data = MediaQueryData.fromWindow(window);

    return Column(
      children: <Widget>[
        Expanded(
          child: Transform.translate(
            offset: Offset(0, (data.size.height - data.padding.top - data.padding.bottom - (Device.get().isTablet ? 100 : 50)) / 8),
            child: Transform.scale(
              scale: 1.2,
              child: Column(
                children: <Widget>[
                  Expanded(
                    child: Container(
                      width: 179,
                      alignment: Alignment.bottomCenter,
                      child: Transform.scale(
                        scale: 1.5,
                        alignment: Alignment.topCenter,
                        child: _People(),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Container(),
                  ),
                ],
              ),
            ),
          ),
        ),
        Container(height: Device.get().isTablet ? 100 : 50),
        Container(height: MediaQuery.of(context).padding.bottom),
      ],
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
