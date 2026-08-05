import 'package:bestBrain/dialog/pet_task_dialog/pet_task_model.dart';
import 'package:bestBrain/dialog/reward_success_dialog/reward_light_coin_dialog.dart';
import 'package:bestBrain/dialog/show_scale_rebound_dialog.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/ad/ad_proxy.dart';
import 'package:bestBrain/model/db/provider/pet_task_db_provider.dart';
import 'package:bestBrain/model/provider/player_model.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/feedback_util.dart';
import 'package:bestBrain/widgets/stroke_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

Future showPetTaskDoubleReceiveDialog(BuildContext context, {int? light, int? coin, String? taskName, PetTaskDbProvider? db}) async {
  return await showScaleReboundDialog(
    routeName: "dialog_pet_family_task",
    context: context,
    builder: (context) => WillPopScope(
      child: _PetTaskDoubleReceive(light!, coin!, taskName!, db!),
      onWillPop: () async => true,
    ),
  );
}

class _PetTaskDoubleReceive extends StatelessWidget {
  const _PetTaskDoubleReceive(this.light, this.coin, this.taskName, this.db);

  final int light;

  final int coin;

  final String taskName;

  final PetTaskDbProvider db;

  @override
  Widget build(BuildContext context) {
    final model = Provider.of<PetTaskModel>(context, listen: false);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Center(
        child: Container(
          width: 330.w,
          height: 443.w,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.all(Radius.circular(27.w)),
            border: Border.all(color: Colors.black, width: 2.w),
          ),
          child: Stack(
            children: [
              Positioned(
                top: 0,
                right: 69.w,
                child: Transform.translate(
                    offset: Offset(0.0, -30.w),
                    child: _Tip()),
              ),
              Column(
                children: [
                  SizedBox(height: 30.w),
                  Image.asset(R.assetsImagesPetTaskReceiveImage, width: 234.w, height: 207.w),
                  Text(
                    S.of(context).thisReward,
                    style: TextStyle(
                      fontSize: 18.sp,
                      color: Colors.black,
                      fontWeight: FontWeight.w900
                    ),
                  ),
                  SizedBox(height: 4.w),
                  Container(
                    width: 249.w,
                    height: 62.w,
                    decoration: BoxDecoration(
                      color: Color(0xfff1f1f1),
                      borderRadius: BorderRadius.all(Radius.circular(31.w)),
                    ),
                    alignment: Alignment.center,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if(light != null)
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Image.asset(R.assetsImagesStoreLightBulb, width: 38.w, height: 39.w),
                            SizedBox(width: 1.w),
                            Text(
                              '+$light',
                              style: TextStyle(
                                  fontSize: 22.sp,
                                  fontWeight: FontWeight.w900,
                                  color: Colors.black
                              ),
                            ),
                            SizedBox(width: 35.w),
                          ],
                        ),
                        if(coin != null)
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Image.asset(R.assetsImagesIcGameCoin, width:  38.w, height: 39.w),
                            SizedBox(width: 4.w),
                            Text(
                              '+$coin',
                              style: TextStyle(
                                  fontSize: 22.sp,
                                  fontWeight: FontWeight.w900,
                                  color: Colors.black
                              ),
                            )
                          ],
                        )
                      ],
                    ),
                  ),
                  SizedBox(height: 33.w),
                  Align(
                    alignment: Alignment.center,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        GestureDetector(
                          onTap: () {
                            umengEvent(name: 'pet_task_receiver', label: '$taskName');
                            model.endTask(db);

                            FeedbackUtil.click();
                            Navigator.of(context).pop();
                            Provider.of<PlayerModel>(context, listen: false).logic
                                .add(light: light ?? 0, coin: coin ?? 0, method: "宠物任务奖励");
                            showRewardSuccessDialog(context, light: light, coin: coin);
                          },
                          child: Container(
                            width: 140.w,
                            height: 56.w,
                            decoration: BoxDecoration(image: DecorationImage(image: AssetImage(R.assetsImagesCoinsNotEnoughClose))),
                            alignment: Alignment.center,
                            child: StrokeTextWidget(
                              text: S.of(context).receive,
                              fontSize: 22.sp,
                              fontFamily: '',
                              fontWeight: FontWeight.w900,
                              strokeWidth: 2.w,
                            )
                          ),
                        ),
                        SizedBox(width: 9.w),
                        GestureDetector(
                          onTap: () async {
                            FeedbackUtil.click();
                            bool isRewarded = await showRewarded(context, '宠物任务看广告双倍奖励');
                            if (isRewarded) {
                              umengEvent(name: 'pet_task_receiver_double', label: '$taskName');
                              model.endTask(db);

                              Navigator.of(context).pop();
                              Provider.of<PlayerModel>(context, listen: false).logic
                                  .add(light: (light ?? 0) * 2, coin: (coin ?? 0) * 2, method: "宠物任务奖励");
                              if (light == null) {
                                showRewardSuccessDialog(context, coin: coin * 2);
                              } else {
                                showRewardSuccessDialog(context, light: light * 2, coin: coin * 2);
                              }
                            }
                          },
                          child: Container(
                            width: 140.w,
                            height: 56.w,
                            decoration: BoxDecoration(image: DecorationImage(image: AssetImage(R.assetsImagesSignInSuccessReturn))),
                            child: Stack(
                              children: [
                                Align(
                                  alignment: Alignment.center,
                                  child: StrokeTextWidget(
                                    text: 'x2',
                                    fontSize: 22.sp,
                                    fontFamily: '',
                                    fontWeight: FontWeight.w900,
                                    strokeWidth: 2.w,
                                  )
                                ),
                                Positioned(
                                    top: 0.w,
                                    right: 0.w,
                                    child: Transform.translate(
                                        offset: Offset(0.0, -12.w),
                                        child: Image.asset(R.assetsImagesPetTaskDialogWatchVideo, width: 33.w, height: 31.w)))
                              ],
                            )
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}

class _Tip extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 149.w,
      height: 59.w,
      decoration: BoxDecoration(image: DecorationImage(image: AssetImage(R.assetsImagesPetTaskReceiveTipBg))),
      alignment: Alignment(0.0, -0.2),
      child: Text(
        S.of(context).thankYouVeryMuch,
        style: TextStyle(fontSize: 13.sp, color: Colors.black, fontWeight: FontWeight.bold),
      ),
    );
  }
}
