import 'package:flutter/material.dart';

import 'child/home_bottom_pet.dart';
import 'child/home_pet_content.dart';
import 'child/home_pet_bg.dart';
import 'child/home_pet_tap.dart';
import 'child/home_push_ad.dart';
import 'child/home_pet_top.dart';
import 'child/pet_edit_home.dart';
import 'package:flutter_screenutil/size_extension.dart';

class HomePetPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      fit: StackFit.expand,
      children: <Widget>[
        HomePetBg(),
        HomePetTap(),
        Positioned(
          top: 125.w,
          right: 0,
          child: HomePushAd(),
        ),
        Center(
          child: IgnorePointer(
            child: HomePetContent(),
          ),
        ),
        Align(
          alignment: Alignment.topCenter,
          child: HomePetTop(),
        ),
        Align(
          alignment: Alignment.topLeft,
          child: PetEditHome(),
        ),
        Align(
          alignment: Alignment.bottomCenter,
          child: HomeBottomPet(),
        ),
      ],
    );
  }
}
