import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/convert_tablet_size.dart';
import 'package:flutter/material.dart';
import 'package:native_color/native_color.dart';

class HomeTutorialStep2 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Transform.translate(
      offset: Offset(convertWidth(context, -190), convertWidth(context, -120)),
      child: Container(
        width: convertWidth(context, 190),
        height: convertWidth(context, 65),
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage(R.assetsImagesIcHomeTutorialTextRightBg)),
        ),
        alignment: Alignment(0, -0.2),
        padding: EdgeInsets.symmetric(horizontal: 10),
        child: Text(
          S.of(context).home_tutorial_step2,
          style: TextStyle(color: HexColor('#28272B'), fontSize: 14, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
