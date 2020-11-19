import 'package:bestBrain/model/provider/home_pet_model.dart';
import 'package:bestBrain/r.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/size_extension.dart';
import 'package:provider/provider.dart';

class PetEdit extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      highlightColor: Colors.transparent,
      splashColor: Colors.transparent,
      onTap: () => Provider.of<HomePetModel>(context, listen: false).logic.onPetEdit(),
      child: Image.asset(
        R.assetsImagesIcPetEdit,
        width: 63.w,
      ),
    );
  }
}

class PetLockEdit extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Image.asset(
      R.assetsImagesIcPetEditLock,
      width: 63.w,
    );
  }
}