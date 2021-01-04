import 'package:bestBrain/model/provider/home_pet_model.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/model/provider/player_model.dart';
import 'package:bestBrain/pages/home_page/child/home_pet_page/child/mark_tag.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/widgets/stroke_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/size_extension.dart';
import 'package:provider/provider.dart';
import 'package:route_observer_mixin/route_observer_mixin.dart';

class ClothesUpgrade extends StatefulWidget {
  @override
  _ClothesUpgradeState createState() => _ClothesUpgradeState();
}

class _ClothesUpgradeState extends State<ClothesUpgrade> with RouteAware, RouteObserverMixin {

  bool _isClick = false;

  @override
  void didPopNext() {
    super.didPopNext();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      highlightColor: Colors.transparent,
      splashColor: Colors.transparent,
      onTap: () {
        Provider.of<HomePetModel>(context, listen: false).logic.onDecorationUpgrade();
        setState(() {
          _isClick = true;
        });
      },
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
            Visibility(
              visible: !_isClick,
              child: Positioned(
                top: 0,
                right: 3.w,
                child: _RedPoint(),
              ),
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
      builder: (_, isShow, child) => isShow ? MarkTag() : SizedBox.shrink(),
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
