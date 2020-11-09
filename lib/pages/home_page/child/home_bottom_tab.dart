import 'dart:ui';

import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/provider/home_model.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/pages/home_page/child/home_pet_page/child/home_pet_change_anim.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/convert_tablet_size.dart';
import 'package:bestBrain/widgets/tmp_admob_banner.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeBottomTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var offsetWidth = (MediaQueryData.fromWindow(window).size.width - (convertWidth(context, 72) * 4)) / 5;

    return HomePetSlideAnim(
      tween: Tween<Offset>(begin: Offset.zero, end: Offset(0, 1)),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Stack(
              children: <Widget>[
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: <Widget>[
                    _FirstTab(),
                    _TabMainLine(),
                    _TabDetective(),
                    _TabBall(),
                  ],
                ),
                Positioned(
                  right: offsetWidth,
                  child: Container(
                    key: Provider.of<HomeModel>(context, listen: false).groupTabKey,
                    width: convertWidth(context, 72) * 3 + offsetWidth * 2,
                    height: convertWidth(context, 69),
                  ),
                ),
              ],
            ),
            SizedBox(height: convertTableWidth(context, 9)),
            TmpAdMobBanner(),
          ],
        ),
      ),
    );
  }
}

class _FirstTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<PetModel, bool>(
      key: Provider.of<HomeModel>(context, listen: false).petTabKey,
      builder: (_, isComplete, child) => isComplete == true ? _TabPet() : _TabEgg(),
      selector: (_, model) => model.isComplete,
    );
  }
}

class _TabEgg extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<HomeModel, bool>(
      builder: (_, selected, child) => _TabItem(
        image: selected ? R.assetsImagesTabHomeEggTrue : R.assetsImagesTabHomeEggFalse,
        text: S.of(context).pet,
        page: PAGE_PET,
      ),
      selector: (_, model) => model.page == PAGE_PET,
    );
  }
}

class _TabPet extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<HomeModel, bool>(
      builder: (_, selected, child) => _TabItem(
        image: selected ? R.assetsImagesTabHomePetTrue : R.assetsImagesTabHomePetFalse,
        text: S.of(context).pet_duck,
        page: PAGE_PET,
      ),
      selector: (_, model) => model.page == PAGE_PET,
    );
  }
}

class _TabMainLine extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<HomeModel, bool>(
      key: Provider.of<HomeModel>(context, listen: false).mainLineTabKey,
      builder: (_, selected, child) => _TabItem(
        image: selected ? R.assetsImagesTabHomeMainLineTrue : R.assetsImagesTabHomeMainLineFalse,
        text: S.of(context).mainLine,
        page: PAGE_MAIN_LINE,
      ),
      selector: (_, model) => model.page == PAGE_MAIN_LINE,
    );
  }
}

class _TabDetective extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<HomeModel, bool>(
      builder: (_, selected, child) => _TabItem(
        image: selected ? R.assetsImagesTabHomeDetectiveTrue : R.assetsImagesTabHomeDetectiveFalse,
        text: S.of(context).detective,
        page: PAGE_DETECTIVE,
      ),
      selector: (_, model) => model.page == PAGE_DETECTIVE,
    );
  }
}

class _TabBall extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<HomeModel, bool>(
      builder: (_, selected, child) => _TabItem(
        image: selected ? R.assetsImagesTabHomeBallTrue : R.assetsImagesTabHomeBallFalse,
        text: S.of(context).ball,
        page: PAGE_BALL,
      ),
      selector: (_, model) => model.page == PAGE_BALL,
    );
  }
}

class _TabItem extends StatelessWidget {
  final String image;
  final String text;
  final int page;

  _TabItem({this.image, this.text, this.page, Key key}) : super(key: ValueKey(image));

  @override
  Widget build(BuildContext context) {
    return InkWell(
      highlightColor: Colors.transparent,
      splashColor: Colors.transparent,
      onTap: () => Provider.of<HomeModel>(context, listen: false).logic.onChangePage(page),
      child: Container(
        width: convertWidth(context, 72),
        height: convertWidth(context, 69),
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage(image)),
        ),
        alignment: Alignment.bottomCenter,
        child: Container(
          height: convertWidth(context, 26),
          alignment: Alignment.center,
          child: OverflowBox(
            maxHeight: convertWidth(context, 40),
            maxWidth: convertWidth(context, 100),
            child: Text(
              text,
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
              maxLines: 1,
            ),
          ),
        ),
      ),
    );
  }
}
