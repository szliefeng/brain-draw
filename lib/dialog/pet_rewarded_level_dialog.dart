import 'dart:async';
import 'dart:ui';

import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/dialog/reward_success_dialog/reward_light_coin_dialog.dart';
import 'package:bestBrain/dialog/show_scale_rebound_dialog.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/ad/ad_proxy.dart';
import 'package:bestBrain/model/bean/pet_rewarded_level_bean.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/pet_rewarded_level_model.dart';
import 'package:bestBrain/model/provider/player_model.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/widgets/ad_show_point_mixin.dart';
import 'package:bestBrain/widgets/stroke_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:bestBrain/utils/supercharged_compat.dart';

Future showPetRewardedLevelDialog(BuildContext context, PetRewardedLevelBean bean, {int count = 0, bool replace = false}) async {
  // WillPopScope  ;  onWillPop: () async => false  ; 禁止返回键关闭dialog
  return showScaleReboundDialog(
    routeName: "dialog_pet_rewarded_level",
    context: context,
    builder: (context) => WillPopScope(
      child: _PetRewardedLevelDialog(count, replace, bean),
      onWillPop: () async => false,
    ),
  );
}

class _PetRewardedLevelDialog extends StatefulWidget {
  const _PetRewardedLevelDialog(this.count, this.replace, this.bean);

  final int count;

  final bool replace;

  final PetRewardedLevelBean bean;

  @override
  __PetRewardedLevelDialogState createState() => __PetRewardedLevelDialogState();
}

class __PetRewardedLevelDialogState extends State<_PetRewardedLevelDialog> {
late   Timer? _timer;

  int _time = 0;

  final int maxTime = 5;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(1.seconds, (timer) {
      setState(() {
        _time ++;
      });

      debugPrint("time --> $_time");
      if (_time >= 5) {
        _timer?.cancel();
        Navigator.of(context).pop(false);
      }
    });
  }

  @override
  void dispose() {
    super.dispose();
    _timer?.cancel();
    _timer = null;
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Center(
        child: Container(
          width: 306.w,
          height: 382.w,
          decoration: BoxDecoration(image: DecorationImage(image: AssetImage(widget.bean.petDialogBg!))),
          child: Stack(
            children: [
              Positioned(
                right: 5.w,
                top: 7.w,
                child: InkWell(
                  splashColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  onTap: () {
                    umengEvent(name: 'click_pet_rewarded_level_close');
                    Navigator.of(context).pop(false);
                    _timer?.cancel();
                  },
                  child: Padding(
                    padding: EdgeInsets.all(13.w),
                    child: Image.asset(R.assetsImagesIcClose, width: 17.w, height: 17.w),
                  ),
                ),
              ),
              Positioned(top: 85.w, left: 102.w, child: _Countdown(maxTime, _time)),
              Positioned(
                bottom: 33.w,
                left: 0,
                right: 0,
                child: _RewardedButton(widget.count, widget.replace, _timer, widget.bean),
              ),
              Positioned(
                left: 24.w,
                top: 0,
                child: Transform.translate(
                  offset: Offset(0.0, -30.w),
                  child: _Tip(),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

class _Countdown extends StatelessWidget {

  const _Countdown(this.maxTime, this.time);

  final int maxTime;
  final int time;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100.w,
      height: 100.w,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.red,
      ),
      child: StrokeTextWidget(
        text: "${maxTime - time}",
        fontSize: 64.sp,
        fontWeight: FontWeight.w900,
        strokeWidth: 4.w,
      ),
    );
  }
}

class _RewardedButton extends StatelessWidget {
  const _RewardedButton(this.count, this.replace, this.timer, this.bean);

  final int count;

  final bool replace;

  final Timer? timer;

  final PetRewardedLevelBean bean;

  @override
  Widget build(BuildContext context) {
    final model = Provider.of<PetRewardedLevelModel>(context,listen: false);
    final dbProvider = model.getPetDbProvider(bean.petName!);
    final int status = dbProvider.petStatus;

    final String imageBg = status == -1 ? R.assetsImagesIcGoNowBg : R.assetsImagesDetectiveRestart;
    final double padding = status == -1 ? 70.w : 0.0;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          child: Text(
            S.of(context).countTimesLeftToday(count),
            style: TextStyle(fontSize: 16.sp, color: Colors.black, fontWeight: FontWeight.bold),
          ),
        ),
        SizedBox(height: 12.w),
        AdShowPointWidget(
          adType: '激励',
          adPosition: '内容_解锁鸭鸭关卡',
          child: InkWell(
            splashColor: Colors.transparent,
            highlightColor: Colors.transparent,
            onTap: () async {
              umengEvent(name: 'click_pet_rewarded_level_ad');
              timer?.cancel();
              if (status == -1) {
                var bool = await showRewarded(context, '内容_解锁鸭鸭关卡');
                if (bool) {
                  model.updatePetLevelDb(bean.petName!, 0);
                  Navigator.of(context).pop(true);
                  PageConfig.instance.startPetRewardedLevelPage(context, selectLevel: model.getLevelIndex(bean.petName!), replace: replace);
                } else {
                  Navigator.of(context).pop(false);
                }
              } else if (status == 0) {
                Navigator.of(context).pop(true);
                PageConfig.instance.startPetRewardedLevelPage(context, selectLevel: model.getLevelIndex(bean.petName!), replace: replace);
              }
            },
            child: Container(
              width: 236.w,
              height: 62.w,
              decoration: BoxDecoration(image: DecorationImage(image: AssetImage(imageBg))),
              padding: EdgeInsets.only(left: padding),
              alignment: Alignment.center,
              child: StrokeTextWidget(
                text: S.of(context).challenge,
                fontWeight: FontWeight.w900,
                fontSize: 22.sp,
                strokeWidth: 3.w,
              ),
            ),
          ),
        )
      ],
    );
  }
}

class _Tip extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 188.w,
      height: 60.w,
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(R.assetsImagesPetRewardedLevelDialogTipBg)),
      ),
      alignment: Alignment(0.0, -0.3),
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      child: Text(
          S.of(context).saveMyChild,
          style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold, color: Colors.black),
          textAlign: TextAlign.center,
        ),
    );
  }
}
