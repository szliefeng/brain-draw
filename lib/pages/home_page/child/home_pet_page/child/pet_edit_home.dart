import 'package:bestBrain/model/provider/home_model.dart';
import 'package:bestBrain/pages/home_page/child/home_pet_page/child/home_pet_change_anim.dart';
import 'package:bestBrain/r.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PetEditHome extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return HomePetSlideAnim(
      tween: Tween<Offset>(begin: Offset(-1, 0), end: Offset.zero),
      child: Container(
        margin: EdgeInsets.only(top: MediaQuery.of(context).padding.top + 6.5.w, left: 10.5.w),
        child: InkWell(
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
          onTap: () => Provider.of<HomeModel>(context, listen: false).logic.onExitPetEdit(),
          child: Image.asset(
            R.assetsImagesGameTopBarSetting,
            width: 43.w,
          ),
        ),
      ),
    );
  }
}
