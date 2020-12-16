import 'package:bestBrain/model/provider/home_pet_model.dart';
import 'package:bestBrain/r.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/size_extension.dart';
import 'package:provider/provider.dart';

class ClothesUpgrade extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      highlightColor: Colors.transparent,
      splashColor: Colors.transparent,
      onTap: () => Provider.of<HomePetModel>(context, listen: false).logic.onDecorationUpgrade(),
      child: Image.asset(
        R.assetsImagesIcPetEdit,
        width: 63.w,
      ),
    );
  }
}

class ClothesUpgradeLock extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () => Provider.of<HomePetModel>(context, listen: false).logic.onClothesNoComplete(),
      child: Image.asset(
        R.assetsImagesIcPetEditLock,
        width: 63.w,
      ),
    );
  }
}

class ClothesUpgradeMax extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () => Provider.of<HomePetModel>(context, listen: false).logic.onClothesNoMax(),
      child: Container(
        color: Colors.red,
        width: 63.w,
        height: 63.w,
      ),
    );
  }
}
