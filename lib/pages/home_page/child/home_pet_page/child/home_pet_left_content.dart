import 'package:bestBrain/pages/home_page/child/home_pet_page/child/home_pet_change_anim.dart';
import 'package:bestBrain/pages/home_page/child/home_pet_page/child/pet_edit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/size_extension.dart';

import 'scene_upgrade.dart';

class HomePetLeftContent extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return HomePetSlideAnim(
      tween: Tween<Offset>(begin: Offset.zero, end: Offset(-1, 0)),
      child: Padding(
        padding: EdgeInsets.only(left: 14.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            SceneUpgrade(),
            SizedBox(height: 8.w),
            PetEdit(),
          ],
        ),
      ),
    );
  }
}
