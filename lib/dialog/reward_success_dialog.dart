import 'dart:ui';

import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/dialog/show_scale_rebound_dialog.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/feedback_util.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:bestBrain/widgets/stroke_text_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

enum RewardStatus { store, signIn }

Future showRewardSuccessDialog(BuildContext context, {int award = 2, int coin,RewardStatus rewardStatus = RewardStatus.store}) {
  // WillPopScope  ;  onWillPop: () async => false  ; 禁止返回键关闭dialog
  return showScaleReboundDialog(
    routeName: "dialog_reward_success",
    context: context,
    builder: (context) => WillPopScope(
      child: _RewardSuccessDialog(award, coin,rewardStatus),
      onWillPop: () async => false,
    ),
  );
}

class _RewardSuccessDialog extends StatelessWidget {
  final int award;

  final int coin;

  final RewardStatus rewardStatus;

  _RewardSuccessDialog(this.award, this.coin,this.rewardStatus);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
        child: Container(
          alignment: Alignment(0.0, -0.1),
          padding: EdgeInsets.symmetric(horizontal: 14),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                constraints: BoxConstraints(maxWidth: 316 * 1.1, maxHeight: 222 * 1.1),
                child: AspectRatio(
                  aspectRatio: 316 / 222,
                  child: Stack(
                    children: <Widget>[
                      Positioned.fill(
                          child: Image.asset(
                        R.assetsImagesSignInSuccessBg,
                        fit: BoxFit.contain,
                      )),
                      Align(
                        alignment: Alignment.topCenter,
                        child: Container(
                          height: 36,
                          alignment: Alignment.center,
                          child: Text(
                            S.of(context).Success,
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.black,
                              fontFamily: getFamilyName(context),
                              fontWeight: getFontWeight(context),
                            ),
                          ),
                        ),
                      ),
                      Align(
                        alignment: Alignment(0.0, 0.2),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: <Widget>[
                                Image.asset(
                                  R.assetsImagesStoreLightPic,
                                  width: 52,
                                  height: 52,
                                  fit: BoxFit.contain,
                                ),
                                StrokeTextWidget(
                                  text: "+$award",
                                  fontWeight: FontWeight.w500,
                                  fontSize: 30,
                                  strokeWidth: 0,
                                  secondColor: Colors.black,
                                )
                              ],
                            ),
                            SizedBox(height: 19),
                            if(coin != null)
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: <Widget>[
                                Image.asset(
                                  R.assetsImagesStoreCoinPic,
                                  width: 52,
                                  height: 52,
                                  fit: BoxFit.contain,
                                ),
                                StrokeTextWidget(
                                  text: "+$coin",
                                  fontWeight: FontWeight.w500,
                                  fontSize: 30,
                                  strokeWidth: 0,
                                  secondColor: Colors.black,
                                )
                              ],
                            ),
                          ],
                        ),
                      ),
                      Align(
                        alignment: Alignment(1.0,-0.8),
                        child: _Close(rewardStatus == RewardStatus.signIn),
                      )
                    ],
                  ),
                ),
              ),
              SizedBox(height: 23),
              Selector<GlobalModel, bool>(
                selector: (context, model) => model.isGameToStore,
                builder: (context, isGameToStore, child) => isGameToStore
                    ? GestureDetector(
                        onTap: () {
                          FeedbackUtil.click();
                          Navigator.of(context).pop();
                        },
                        child: Container(
                          width: 140,
                          height: 56,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                              image: DecorationImage(
                            image: AssetImage(R.assetsImagesSignInSuccessGoPlay),
                          )),
                          child: StrokeTextWidget(
                            text: S.of(context).OK,
                            fontWeight: getFontWeight(context),
                            fontFamily: getFamilyName(context),
                            strokeWidth: 4,
                            fontSize: 22,
                          ),
                        ),
                      )
                    : Row(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          GestureDetector(
                            onTap: () async {
                              FeedbackUtil.click();
                              var sp = await SpUtil.instance;
                              int customsPass = sp.getInt(SharedPreferencesKeys.customsPass) ?? 0;
                              PageConfig.instance.popToHome(context);

                              if (customsPass >= gameNormalList.length) {
                                ///表示已通关
                                PageConfig.instance.startGameCompletePage(context);
                              } else {
                                PageConfig.instance.startGamePage(context);
                              }
                            },
                            child: Container(
                              width: 140,
                              height: 56,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                  image: DecorationImage(
                                image: AssetImage(R.assetsImagesSignInSuccessGoPlay),
                              )),
                              child: StrokeTextWidget(
                                text: S.of(context).goPlay,
                                fontWeight: getFontWeight(context),
                                fontFamily: getFamilyName(context),
                                strokeWidth: 4,
                                fontSize: 22,
                              ),
                            ),
                          ),
                          SizedBox(width: 7),
                          GestureDetector(
                            onTap: () {
                              FeedbackUtil.click();
                              if(rewardStatus == RewardStatus.store){
                                Navigator.of(context).pop();
                              }else{
                                PageConfig.instance.popToHome(context);
                              }
                            },
                            child: Container(
                              width: 140,
                              height: 56,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                  image: DecorationImage(
                                image: AssetImage(R.assetsImagesSignInSuccessReturn),
                              )),
                              child: StrokeTextWidget(
                                text: rewardStatus == RewardStatus.store ? S.of(context).reward_dialog_return : S.of(context).backHome,
                                fontWeight: getFontWeight(context),
                                fontFamily: getFamilyName(context),
                                strokeWidth: 4,
                                fontSize: 22,
                              ),
                            ),
                          )
                        ],
                      ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

class _Close extends StatelessWidget {

  final bool isVisible;

  const _Close(this.isVisible);

  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: isVisible,
      child: InkWell(
        onTap: ()=> Navigator.pop(context),
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Image.asset(
            R.assetsImagesIcClose,
            width: 17,
          ),
        ),
      ),
    );
  }
}
