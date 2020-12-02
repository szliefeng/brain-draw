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
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/size_extension.dart';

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
      body: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
        child: Center(
          child: SizedBox(
            width: 342.tws_1_5,
            height: 251.tws_1_5,
            child: Stack(
              children: [
                Container(
                  width: 342.tws_1_5,
                  height: 251.tws_1_5,
                  alignment: Alignment.center,
                  decoration:
                      BoxDecoration(image: DecorationImage(image: AssetImage(R.assetsImagesPetChallengeDialogBg))),
                  child: _PetLevelList(),
                ),
                Align(alignment: Alignment.topCenter, child: _Title()),
                Positioned(top: 4.tws_1_5, right: 4.tws_1_5, child: _Close()),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PetLevelList extends StatelessWidget {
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
      ),
    );
  }
}

class _PetItem extends StatelessWidget {
  const _PetItem({this.status, this.bean});

  final int status;

  final PetRewardedLevelBean bean;

  @override
  Widget build(BuildContext context) {
    final btnImage = status == -1
        ? Image.asset(R.assetsImagesPetChallengeWatchVideo, width: 87.tws_1_5, height: 40.tws_1_5)
        : status == 0
            ? Image.asset(R.assetsImagesPetChallengeDialogGoOn, width: 86.tws_1_5, height: 33.tws_1_5)
            : Image.asset(R.assetsImagesPetChallengeDialogFinish, width: 86.tws_1_5, height: 33.tws_1_5);
    final text = status == 1 ? S.of(context).cleared : S.of(context).challenge;

    final model = Provider.of<PetRewardedLevelModel>(context, listen: false);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4.tws_1_5),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            height: 22.tws_1_5,
          ),
          Container(
            width: 100.tws_1_5,
            height: 126.tws_1_5,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.all(Radius.circular(22.tws_1_5)),
              border: Border.all(color: Colors.black, width: 2.tws_1_5),
            ),
            child: Image.asset(bean.profileBean.animationEffect),
          ),
          SizedBox(height: 13.tws_1_5),
          InkWell(
            onTap: () async{
              if(status == -1) {
                var bool = await showRewarded(context);
                if (bool) {
                  model.updatePetLevelDb(bean.petName, 0);
                  Navigator.of(context).pop(true);
                  PageConfig.instance.startPetRewardedLevelPage(context, selectLevel: model.getLevelIndex(bean.petName));
                } else {
                  Navigator.of(context).pop(false);
                }
              } else if (status == 0) {
                Navigator.of(context).pop(true);
                PageConfig.instance.startPetRewardedLevelPage(context, selectLevel: model.getLevelIndex(bean.petName));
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
    return Transform.translate(
      offset: Offset(0.0, -18.tws_1_5),
      child: Container(
        width: 132.tws_1_5,
        height: 41.tws_1_5,
        alignment: Alignment.center,
        decoration: BoxDecoration(image: DecorationImage(image: AssetImage(R.assetsImagesPetChallengeTitleBg))),
        child: Text(
          S.of(context).petLevel,
          style: TextStyle(color: Colors.black, fontSize: 18.sp, fontWeight: FontWeight.w700),
        ),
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
        padding: EdgeInsets.all(13.w),
        child: Image.asset(R.assetsImagesIcClose, width: 12.tws_1_5, height: 12.tws_1_5),
      ),
    );
  }
}
