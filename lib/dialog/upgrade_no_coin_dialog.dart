import 'dart:async';
import 'dart:ui';

import 'package:bestBrain/dialog/reward_success_dialog/reward_light_coin_dialog.dart';
import 'package:bestBrain/dialog/show_scale_rebound_dialog.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/ad/ad_proxy.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/player_model.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/widgets/ad_show_point_mixin.dart';
import 'package:bestBrain/widgets/stroke_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:bestBrain/utils/supercharged_compat.dart';

Future showUpgradeNoCoinDialog(BuildContext context, {int count = 0}) async {
  // WillPopScope  ;  onWillPop: () async => false  ; 禁止返回键关闭dialog
  return showScaleReboundDialog(
    routeName: "dialog_upgrade_no_coin",
    context: context,
    builder: (context) => WillPopScope(
      child: _UpgradeNoCoinDialog(count),
      onWillPop: () async => false,
    ),
  );
}

class _UpgradeNoCoinDialog extends StatefulWidget {
  const _UpgradeNoCoinDialog(this.count);

  final int count;

  @override
  __UpgradeNoCoinDialogState createState() => __UpgradeNoCoinDialogState();
}

class __UpgradeNoCoinDialogState extends State<_UpgradeNoCoinDialog> {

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
        Navigator.of(context).pop();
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
          height: 389.w,
          decoration: BoxDecoration(image: DecorationImage(image: AssetImage(R.assetsImagesUpgradeNoCoinDialogBg))),
          child: Stack(
            children: [
              Positioned(
                right: 5.w,
                top: 7.w,
                child: InkWell(
                  splashColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  onTap: () {
                    umengEvent(name: 'click_no_coin_dialog_close');
                    Navigator.of(context).pop();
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
                bottom: 62.w,
                left: 0,
                right: 0,
                child: _RewardedButton(widget.count, _timer),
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
  const _RewardedButton(this.count, this.timer);

  final int count;

  final Timer? timer;

  @override
  Widget build(BuildContext context) {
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
          adPosition: '物品_金币不足的弹框观看激励广告获得奖励',
          child: InkWell(
            splashColor: Colors.transparent,
            highlightColor: Colors.transparent,
            onTap: () async {
              umengEvent(name: 'click_no_coin_dialog_ad');
              timer?.cancel();
              var bool = await showRewarded(context, '物品_金币不足的弹框观看激励广告获得奖励', gameMode: petRewarded);
              if (bool) {
                Provider.of<PlayerModel>(context, listen: false)
                    .logic
                    .addCoin(20, method: '宠物界面没有金币观看激励广告获得奖励');
                Navigator.of(context).pop();
                await showRewardSuccessDialog(context, coin: 20);
              }else {
                Navigator.of(context).pop();
              }
            },
            child: Container(
              width: 236.w,
              height: 62.w,
              decoration: BoxDecoration(image: DecorationImage(image: AssetImage(R.assetsImagesIcGameAdCoinBg))),
              alignment: Alignment(0.54, 0.0),
              child: StrokeTextWidget(
                text: "+20",
                fontWeight: FontWeight.w900,
                fontSize: 26.sp,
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
      width: 173.w,
      height: 60.w,
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(R.assetsImagesIcPetSpeakBg)),
      ),
      alignment: Alignment(0.0, -0.3),
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      child: Text(
        S.of(context).reward_of_gold,
        style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold, color: Colors.black),
        textAlign: TextAlign.center,
      ),
    );
  }
}
