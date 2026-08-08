import 'dart:ui';

import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/provider/home_model.dart';
import 'package:bestBrain/model/provider/lock_mode_model.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/pages/home_page/child/home_pet_page/child/home_pet_change_anim.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/widgets/tmp_admob_banner.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:bestBrain/utils/tablet_size_extension.dart';

class HomeBottomTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var offsetWidth = (MediaQueryData.fromWindow(window).size.width - (72.w * 3)) / 5;

    return HomePetSlideAnim(
      tween: Tween<Offset>(begin: Offset.zero, end: Offset(0, 1)),
      child: SafeArea(
        top: false,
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
                    _TabLockStatus(
                      lockKey: 'rescue_princess',
                      child: _TabStory(),
                      onLockTap: () => Provider.of<HomeModel>(context, listen: false).logic.onLockStory(),
                    ),
                    _TabLockStatus(
                      lockKey: LOCK_DETECTIVE,
                      child: _TabDetective(),
                      onLockTap: () => Provider.of<HomeModel>(context, listen: false).logic.onLockDetective(),
                    ),
                  ],
                ),
                Positioned(
                  right: offsetWidth,
                  child: Container(
                    key: Provider.of<HomeModel>(context, listen: false).groupTabKey,
                    width: 72.w * 2 + offsetWidth * 2,
                    height: 69.w,
                  ),
                ),
              ],
            ),
            SizedBox(height: 9.tws_1_5),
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
    return Selector<PetModel, bool?>(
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
      key: Provider.of<HomeModel>(context, listen: false).mainTabKey,
      builder: (_, selected, child) => _TabItem(
        image: selected ? R.assetsImagesTabHomeMainLineTrue : R.assetsImagesTabHomeMainLineFalse,
        text: S.of(context).mainLine,
        page: PAGE_MAIN_LINE,
      ),
      selector: (_, model) => model.page == PAGE_MAIN_LINE,
    );
  }
}

class _TabStory extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<HomeModel, bool>(
      key: Provider.of<HomeModel>(context, listen: false).storyTabKey,
      builder: (_, selected, child) => _TabItem(
        image: selected ? R.assetsImagesTabHomeStoryTrue : R.assetsImagesTabHomeStoryFalse,
        text: S.of(context).story,
        page: PAGE_STORY,
      ),
      selector: (_, model) => model.page == PAGE_STORY,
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

class _TabLockStatus extends StatelessWidget {
  final String lockKey;
  final Widget child;
  final VoidCallback? onLockTap;

  _TabLockStatus({required this.lockKey, required this.child, this.onLockTap});

  @override
  Widget build(BuildContext context) {
    return Selector<LockModeModel, bool>(
      builder: (_, status, __) => status ? child : _TabLock(onTap: onLockTap),
      selector: (_, model) => model.lockModeMap[lockKey]!.status,
    );
  }
}

class _TabLock extends StatelessWidget {
  final VoidCallback? onTap;

  _TabLock({this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: onTap,
      child: _TabItem(
        image: R.assetsImagesTabHomeLock,
        text: S.of(context).tab_lock_unknown,
        enable: false,
      ),
    );
  }
}

class _TabItem extends StatelessWidget {
  final String? image;
  final String? text;
  final int? page;
  final bool enable;

  _TabItem({this.image, this.text, this.page, this.enable = true});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      highlightColor: Colors.transparent,
      splashColor: Colors.transparent,
      onTap: !enable ? null : () => Provider.of<HomeModel>(context, listen: false).logic.onChangePage(page!, click: true),
      child: Container(
        width: 72.w,
        height: 69.w,
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage(image!)),
        ),
        alignment: Alignment.bottomCenter,
        child: Container(
          height: 26.w,
          alignment: Alignment.center,
          child: OverflowBox(
            maxHeight: 40.w,
            maxWidth: 100.w,
            child: Text(
              text!,
              style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.bold),
              maxLines: 1,
            ),
          ),
        ),
      ),
    );
  }
}
