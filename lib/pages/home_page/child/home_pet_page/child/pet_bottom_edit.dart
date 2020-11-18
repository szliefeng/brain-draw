import 'package:bestBrain/model/provider/pet_edit_model.dart';
import 'package:bestBrain/pages/home_page/child/home_pet_page/child/pet_edit_list.dart';
import 'package:bestBrain/pages/home_page/child/home_pet_page/child/pet_edit_tab.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/widgets/tmp_admob_banner.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/size_extension.dart';

class PetBottomEdit extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        // Align(
        //   alignment: Alignment.centerRight,
        //   child: _Hide(),
        // ),
        SizedBox(height: 2.w),
        PetEditTab(),
        Container(
          color: Colors.white,
          child: SafeArea(
            top: false,
            child: Column(
              children: <Widget>[
                PetEditList(),
                TmpAdMobBanner(),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _Hide extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () => Provider.of<PetEditModel>(context, listen: false).logic.onHide(),
      child: Padding(
        padding: EdgeInsets.all(6.5.w),

        child: Image.asset(
          R.assetsImagesIcHide,
          width: 31.w,
        ),
      ),
    );
  }
}
