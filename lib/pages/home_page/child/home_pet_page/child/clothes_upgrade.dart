import 'package:bestBrain/model/provider/home_pet_model.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/model/provider/player_model.dart';
import 'package:bestBrain/pages/home_page/child/home_pet_page/child/red_point.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/widgets/stroke_text_widget.dart';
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
      child: Container(
        width: 63.w,
        height: 63.w,
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage(R.assetsImagesIcPetEdit)),
        ),
        child: Stack(
          children: <Widget>[
            Align(
              alignment: Alignment(0, -0.30),
              child: _Level(),
            ),
            Align(
              alignment: Alignment(0, 0.68),
              child: _Coin(),
            ),
            Positioned(
              top: 3.w,
              right: 7.w,
              child: _RedPoint(),
            ),
          ],
        ),
      ),
    );
  }
}

class _RedPoint extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector2<PlayerModel, PetModel, bool>(
      builder: (_, isShow, child) => isShow ? RedPoint() : SizedBox.shrink(),
      selector: (_, playerModel, petModel) => petModel.nextUpgradeDecoration != null && playerModel.coin >= petModel.nextUpgradeDecoration.coin,
    );
  }
}

class _Level extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<PetModel, int>(
      builder: (_, level, child) => StrokeTextWidget(
        text: '$level',
        fontSize: 14.sp,
        strokeWidth: 3.w,
      ),
      selector: (_, model) => model.nextUpgradeDecoration?.level,
    );
  }
}

class _Coin extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<PetModel, int>(
      builder: (_, coin, child) => Text(
        '$coin',
        style: TextStyle(fontSize: 12.sp, fontFamily: 'baloob'),
      ),
      selector: (_, model) => model.nextUpgradeDecoration?.coin,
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
        height: 63.w,
      ),
    );
  }
}

class ClothesUpgradeMax extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      highlightColor: Colors.transparent,
      splashColor: Colors.transparent,
      onTap: () => Provider.of<HomePetModel>(context, listen: false).logic.onClothesNoMax(),
      child: Container(
        width: 63.w,
        height: 63.w,
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage(R.assetsImagesIcClothesMaxLevel)),
        ),
        alignment: Alignment(0.0, 0.0),
        child: StrokeTextWidget(
          text: '12',
          fontSize: 16.sp,
          strokeWidth: 3.w,
        ),
      ),
    );
  }
}
