import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/provider/home_model.dart';
import 'package:bestBrain/r.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/size_extension.dart';

class PetContinue extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<HomeModel, bool>(
      builder: (_, isShowPetContinue, child) => isShowPetContinue ? _PetContinue() : SizedBox.shrink(),
      selector: (_, model) => model.isShowPetContinue,
    );
  }
}

class _PetContinue extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 231.w,
      height: 78.w,
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(R.assetsImagesIcPetLevelProgressBg), fit: BoxFit.fill),
      ),
      padding: EdgeInsets.only(bottom: 13.w, right: 15.w, left: 15.w),
      child: Row(
        children: <Widget>[
          Expanded(
            child: _TipText(),
          ),
          _Continue(),
        ],
      ),
    );
  }
}

class _TipText extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(5.w),
        child: Text(
          S.of(context).pet_continue,
          style: TextStyle(color: Colors.black, fontSize: 14.sp, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}

class _Continue extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      highlightColor: Colors.transparent,
      splashColor: Colors.transparent,
      onTap: () => Provider.of<HomeModel>(context, listen: false).logic.onContinue(),
      child: Image.asset(
        R.assetsImagesIcNotificationNext,
        width: 37.w,
        height: 47.w,
      ),
    );
  }
}
