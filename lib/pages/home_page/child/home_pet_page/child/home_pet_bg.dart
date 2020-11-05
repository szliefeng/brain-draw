import 'dart:ui';

import 'package:bestBrain/pages/home_page/child/home_pet_page/child/home_pet_change_anim.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/convert_tablet_size.dart';
import 'package:flutter/material.dart';
import 'package:native_color/native_color.dart';

class HomePetBg extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return HomePetScaleAnim(
      tween: Tween(begin: 1, end: 1 / 0.81),
      child: Container(
        color: HexColor('#757CB5'),
        padding: EdgeInsets.only(bottom: (MediaQueryData.fromWindow(window).size.height - convertTableWidth(context, 360)) * 0.2),
        child: Image.asset(
          R.assetsImagesHomeBg,
          fit: BoxFit.cover,
          alignment: Alignment.bottomCenter,
        ),
      ),
    );
  }
}
