import 'dart:ui';

import 'package:bestBrain/model/provider/jail_model.dart';
import 'package:bestBrain/widgets/svg_people_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class JailPeople extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 125.w,
        height: 330.w,
        margin: EdgeInsets.only(bottom: 10.w),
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
        child: SvgPeopleImage(
          model.peopleSvgPath.getArrestSvg(),
          width: 125.w,
          alignment: Alignment.bottomCenter,
          fit: BoxFit.fitWidth,
        ),
      ),
    );
  }
}
