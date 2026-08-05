import 'dart:ui';

import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/dialog/show_scale_rebound_dialog.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/ad/ad_proxy.dart';
import 'package:bestBrain/model/bean/pet_rewarded_level_bean.dart';
import 'package:bestBrain/model/db/provider/pet_rewarded_db_provider.dart';
import 'package:bestBrain/model/provider/pet_rewarded_level_model.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/widgets/stroke_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:bestBrain/utils/tablet_size_extension.dart';
import 'package:oktoast/oktoast.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

Future showPetChallengeDialog(BuildContext context) async {
  // WillPopScope  ;  onWillPop: () async => false  ; 禁止返回键关闭dialog
  return await showScaleReboundDialog(
    routeName: "dialog_pet_challenge",
    context: context,
    builder: (context) => WillPopScope(
      child: _PetChallengeDialog(),
      onWillPop: () async => false,
    ),
  );
}

class _PetChallengeDialog extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Align(
        alignment: Alignment(0.0, -0.1),
        child: Container(
          width: 342.tws_1_5,
          height: 383.tws_1_5,
          decoration: BoxDecoration(image: DecorationImage(image: AssetImage(R.assetsImagesPetChallengeDialogBg))),
          child: Stack(
            children: [
              Align(
                alignment: Alignment.bottomCenter,
                child: SizedBox(
                  height: 251.tws_1_5,
                  child: FutureBuilder(
                      future: Provider.of<PetRewardedLevelModel>(context, listen: false).getSceneLevel(),
                      initialData: null,
                      builder: (child, snap) => snap.data != null ? _PetLevelList(snap.data) : SizedBox.shrink()),
                ),
              ),
              Positioned(top: 38.tws_1_5, right: 4.tws_1_5, child: _Close()),
              Positioned(top: 65.tws_1_5, right: 50.tws_1_5, child: _Title()),
            ],
          ),
        ),
      ),
    );
  }
}

class _PetLevelList extends StatelessWidget {
  const _PetLevelList(this.unLockSceneLevel);

  final int? unLockSceneLevel;

  @override
  Widget build(BuildContext context) {
    final model = Provider.of<PetRewardedLevelModel>(context, listen: false);
    List<PetRewardedDbProvider> list = model.dbList;

    return ListView.builder(
      scrollDirection: Axis.horizontal,
      shrinkWrap: true,
      itemExtent: 108.tws_1_5,
      itemCount: list.length,
      itemBuilder: (context, index) => _PetItem(
        status: list[index].petStatus,
        bean: model.getPetBean(list[index].petName),
        unLockSceneLevel: unLockSceneLevel,
        unLockLevel: list[index].sceneLevel,
      ),
    );
  }
}

class _PetItem extends StatelessWidget {
  const _PetItem({this.status, this.bean, this.unLockSceneLevel, this.unLockLevel});

  final int? status;

  final PetRewardedLevelBean? bean;

  ///最近一次需要的解锁等级
  final int? unLockSceneLevel;

  ///需要解锁的等级
  final int? unLockLevel;

  @override
  Widget build(BuildContext context) {
    int petStatus = 0;

    var btnImage;
    var text;

    if (status == -1) {
      if (unLockSceneLevel! >= unLockLevel!) {
        //表示可以去玩，但是要看广告
        petStatus = 1;
        btnImage = Image.asset(R.assetsImagesPetChallengeWatchVideo, width: 87.tws_1_5, height: 40.tws_1_5);
        text = S.of(context).ratingGoNow;
      } else {
        //表示场景等级未达到
        petStatus = 2;
        btnImage = Image.asset(R.assetsImagesPetChallengeDialogFinish, width: 86.tws_1_5, height: 33.tws_1_5);
        text = S.of(context).ratingGoNow;
      }
    } else if (status == 0) {
      //表示已看过广告，可以直接去玩
      petStatus = 3;
      btnImage = Image.asset(R.assetsImagesPetChallengeDialogGoOn, width: 86.tws_1_5, height: 33.tws_1_5);
      text = S.of(context).ratingGoNow;
    } else if (status == 1) {
      //表示已过关
      petStatus = 4;
      btnImage = Image.asset(R.assetsImagesPetChallengeDialogFinish, width: 86.tws_1_5, height: 33.tws_1_5);
      text = S.of(context).cleared;
    }

    final model = Provider.of<PetRewardedLevelModel>(context, listen: false);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4.tws_1_5),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            height: 22.tws_1_5,
          ),
          SizedBox(
            width: 100.tws_1_5,
            height: 126.tws_1_5,
            child: Stack(
              children: [
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.all(Radius.circular(22.tws_1_5)),
                      border: Border.all(color: Colors.black, width: 2.tws_1_5),
                    ),
                    child: Image.asset(bean!.profileBean!.animationEffect!),
                  ),
                ),
                Visibility(visible: petStatus == 2, child: _Mask(unLockLevel!)),
                Align(
                    alignment: Alignment.bottomCenter,
                    child: Transform.translate(
                      offset: Offset(0.0, 10.tws_1_5),
                      child: Visibility(
                        visible: petStatus == 4,
                        child: Image.asset(
                          R.assetsImagesEraseHook,
                          width: 39.tws_1_5,
                          height: 39.tws_1_5,
                        ),
                      ),
                    ))
              ],
            ),
          ),
          SizedBox(height: 13.tws_1_5),
          InkWell(
            onTap: () async {
              if (petStatus == 1) {
                var bool = await showRewarded(context, '内容_解锁每日关卡挑战');
                if (bool) {
                  model.updatePetLevelDb(bean!.petName!, 0);
                  Navigator.of(context).pop(true);
                  PageConfig.instance
                      .startPetRewardedLevelPage(context, selectLevel: model.getLevelIndex(bean!.petName!));
                }
              } else if (petStatus == 3) {
                Navigator.of(context).pop(true);
                PageConfig.instance.startPetRewardedLevelPage(context, selectLevel: model.getLevelIndex(bean!.petName!));
              } else if (petStatus == 2) {
                showToast(S.of(context).mainSceneNotEnough);
              }
            },
            child: Container(
              width: 87.tws_1_5,
              height: 40.tws_1_5,
              child: Stack(
                children: [
                  Align(alignment: Alignment.bottomCenter, child: btnImage),
                  Align(
                    alignment: Alignment(0.0, 0.3),
                    child: StrokeTextWidget(
                      text: text,
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w900,
                      strokeWidth: 2.tws_1_5,
                    ),
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}

class _Title extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 171.tws_1_5,
      child: Column(
        children: [
          Text(
            S.of(context).rescueBabyDuck,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: 21.sp, color: Colors.black, fontWeight: FontWeight.w900),
          ),
          SizedBox(height: 7.w),
          Text(
            S.of(context).everyTimeYouPassALevelYouCanSaveA,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(color: Colors.black, fontSize: 14.sp, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}

class _Close extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () {
        Navigator.of(context).pop();
      },
      child: Padding(
        padding: EdgeInsets.all(13.tws_1_5),
        child: Image.asset(R.assetsImagesIcClose, width: 12.tws_1_5, height: 12.tws_1_5),
      ),
    );
  }
}

class _Mask extends StatelessWidget {
  const _Mask(this.level);

  final int level;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.7),
        borderRadius: BorderRadius.all(Radius.circular(22.tws_1_5)),
        border: Border.all(color: Colors.black, width: 2.tws_1_5),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 44.w,
            height: 41.w,
            decoration: BoxDecoration(image: DecorationImage(image: AssetImage(R.assetsImagesPetChallengeUpLevel))),
            alignment: Alignment.center,
            child: StrokeTextWidget(
              text: '$level',
              fontSize: 20.sp,
              fontFamily: '',
              fontWeight: FontWeight.w900,
            ),
          ),
          SizedBox(height: 10.tws_1_5),
          Text(
            S.of(context).mainSceneLevelLevelsCanBeChallenged('$level'),
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white, fontSize: 11.sp, fontWeight: FontWeight.bold),
          )
        ],
      ),
    );
  }
}
