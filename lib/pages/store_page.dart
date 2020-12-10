import 'package:bestBrain/config/screen_config.dart';
import 'package:bestBrain/dialog/reward_success_dialog/reward_light_coin_dialog.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/ad/ad_proxy.dart';
import 'package:bestBrain/model/logic/pay_logic.dart';
import 'package:bestBrain/model/provider/admob_model.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/model/provider/pay_model.dart';
import 'package:bestBrain/model/provider/player_model.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/feedback_util.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:bestBrain/widgets/common_top_bar.dart';
import 'package:bestBrain/widgets/stroke_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_umplus/flutter_umplus.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/size_extension.dart';

class StorePage extends StatefulWidget {
  @override
  _StorePageState createState() => _StorePageState();
}

class _StorePageState extends State<StorePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Color(0xfff1f1f1),
        body: SafeArea(
          child: Stack(
            alignment: Alignment.center,
            children: <Widget>[
              Align(
                alignment: Alignment(0.0, 1.5),
                child: Image.asset(
                  R.assetsImagesStoreBottomBg,
                  height: MediaQuery.of(context).size.height * 0.4,
                  fit: BoxFit.cover,
                ),
              ),
              Positioned(
                top: 49.w + 15.w,
                bottom: bottomAdHeight + 10.w,
                child: Container(
                    width: 352.w,
                    height: 582.w,
                    child: Column(
                      children: [
                        Expanded(
                          child: AspectRatio(
                            aspectRatio: 352 / 562,
                            child: Stack(
                              children: [
                                Positioned.fill(child: Image.asset(R.assetsImagesStoreBg)),
                                Positioned(
                                  left: 20.w,
                                  right: 20.w,
                                  top: 40.w,
                                  bottom: 50.w,
                                  child: Container(
                                      alignment: Alignment.center,
                                      child: StoreWidget()),
                                ),
                                Align(
                                  alignment: Alignment(0.0, -0.97),
                                  child: Text(
                                    S.of(context).store,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24.sp, color: Colors.black),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        InkWell(
                          splashColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          onTap: () {
                            Provider.of<PayModel>(context, listen: false).logic.restorePurchase();
                          },
                          child: Padding(
                            padding: EdgeInsets.all(5.w),
                            child: Text(
                              S.of(context).restore_purchase,
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 14.sp,
                                fontWeight: FontWeight.bold,
                                decorationColor: Colors.black,
                              ),
                            ),
                          ),
                        ),
                      ],
                    )),
              ),
              Align(
                alignment: Alignment.topCenter,
                child: StoreTopBar(
                  onBack: () {
                    umengEvent(name: "store_page_close");
                    FeedbackUtil.click();
                    Navigator.of(context).pop();
                  },
                ),
              ),
            ],
          ),
        ));
  }
}

class StoreWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final double intervalHeight = 5.w;

    return Consumer<PayModel>(
      builder: (context, model, child) => Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Selector<AdMobModel, bool>(
            selector: (context, model) => model.isRewarded,
            builder: (context, isReward, child) => _StoreItem(
              bulbNum: "+1",
              coinNum: null,
              buyText: "",
              buyImage: isReward ? R.assetsImagesStoreAdFree : R.assetsImagesStoreAdNotLoadingBg,
              isReward: isReward,
              click: () async {
                if (!isReward) return;
                FeedbackUtil.click();
                var globalModel = Provider.of<GlobalModel>(context, listen: false);
                var gameMode;
                if (globalModel.isGameToStore) {
                  gameMode = globalModel.curPlayGameMode;
                } else {
                  gameMode = storeRewarded;
                }

                var bool = await showRewarded(context, gameMode: gameMode);
                if (bool) {
                  umengEvent(name: "click_store_tip_1", label: "gameMode:${gameMode}");
                  FlutterUmplus.bonus(1.0, UmengFlag.rewardItem);
                  Provider.of<PlayerModel>(context, listen: false).logic.addLight(1);
                  showRewardSuccessDialog(context, light: 1, type: TYPE_STORE);
                }
              },
            ),
          ),
          SizedBox(height: intervalHeight),
          _StoreItem(
            bulbNum: "+10",
            coinNum: "+100",
            buyText: model.priceTip10.isEmpty ? S.of(context).buy : model.priceTip10,
            buyImage: R.assetsImagesStoreBuy,
            click: () {
              FeedbackUtil.click();
              model.logic.paySku(PayLogic.TIP_10);
            },
          ),
          SizedBox(height: intervalHeight),
          _StoreItem(
            bulbNum: "+20",
            coinNum: "+200",
            buyText: model.priceTip20.isEmpty ? S.of(context).buy : model.priceTip20,
            buyImage: R.assetsImagesStoreBuy,
            click: () {
              FeedbackUtil.click();
              model.logic.paySku(PayLogic.TIP_20);
            },
          ),
          SizedBox(height: intervalHeight),
          _StoreItem(
            bulbNum: "+40",
            coinNum: "+400",
            buyText: model.priceTip40.isEmpty ? S.of(context).buy : model.priceTip40,
            buyImage: R.assetsImagesStoreBuy,
            click: () {
              FeedbackUtil.click();
              model.logic.paySku(PayLogic.TIP_40);
            },
          ),
          SizedBox(height: intervalHeight),
          Selector<PayModel, bool>(
            selector: (context, model) => model.isPayRemoveAd,
            builder: (context, isPayRemoveAd, child) => Visibility(
              visible: !isPayRemoveAd,
              child: _RemoveAdItem(
                buyText: model.priceRemoveAd.isEmpty ? S.of(context).buy : model.priceRemoveAd,
                buyImage: R.assetsImagesStoreBuy,
                click: () {
                  umengEvent(name: "click_store_remove_ad");
                  FeedbackUtil.click();
                  model.logic.paySku(PayLogic.SKU_REMOVE_AD);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StoreItem extends StatelessWidget {
  final String bulbNum;

  final String coinNum;

  final String buyText;

  final String buyImage;

  final VoidCallback click;

  final bool isReward;

  const _StoreItem({this.bulbNum, this.coinNum, this.buyText, this.buyImage, this.click, this.isReward = true});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56.w,
      child: Row(
        children: <Widget>[
          Expanded(
            flex: 7,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Image.asset(R.assetsImagesStoreLightPic, width: 31.w, height: 31.w, fit: BoxFit.contain),
                SizedBox(width: 2.w),
                Expanded(
                  child: Text(
                    bulbNum,
                    maxLines: 1,
                    textAlign: TextAlign.left,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 20.sp, color: Colors.black, fontFamily: 'baloob'),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 8,
            child: Visibility(
              visible: coinNum != null,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  ConstrainedBox(
                      constraints: BoxConstraints(maxWidth: 31.w, maxHeight: 31.w),
                      child: Image.asset(R.assetsImagesStoreCoinPic, fit: BoxFit.contain)),
                  SizedBox(width: 2.w),
                  Expanded(
                    child: Text(
                      coinNum ?? "",
                      maxLines: 1,
                      textAlign: TextAlign.left,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 20.sp, color: Colors.black, fontFamily: 'baloob'),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            flex: 6,
            child: GestureDetector(
              onTap: click,
              child: Container(
                height: isReward ? 53.w : 56.w,
                decoration: BoxDecoration(image: DecorationImage(image: AssetImage(buyImage))),
                alignment: isReward ? Alignment.center : Alignment(0.0, 0.3),
                child: isReward
                    ? StrokeTextWidget(
                        text: buyText,
                        fontSize: 20.sp,
                        fontWeight: getFontWeight(context),
                        fontFamily: 'baloob',
                        strokeWidth: 2.w,
                      )
                    : Text(
                        S.of(context).loading,
                        maxLines: 1,
                        style: TextStyle(color: Colors.black, fontSize: 16.sp, fontWeight: getFontWeight(context), fontFamily: 'baloob'),
                      ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RemoveAdItem extends StatelessWidget {
  final String buyText;

  final String buyImage;

  final VoidCallback click;

  const _RemoveAdItem({this.buyText, this.buyImage, this.click});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56.w,
      child: Row(
        children: <Widget>[
          Expanded(
            flex: 15,
            child: Row(
              children: <Widget>[
                ConstrainedBox(
                    constraints: BoxConstraints(maxHeight: 45.w, maxWidth: 45.w),
                    child: Image.asset(R.assetsImagesStoreRemoveAd, fit: BoxFit.contain)),
                SizedBox(width: 4.w),
                Expanded(
                  flex: 1,
                  child: Text(
                    S.of(context).noAds,
                    maxLines: 1,
                    textAlign: TextAlign.left,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 20.sp, color: Colors.black, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 6,
            child: GestureDetector(
              onTap: click,
              child: Container(
                height: 56.w,
                decoration: BoxDecoration(image: DecorationImage(image: AssetImage(buyImage))),
                alignment: Alignment.center,
                child: StrokeTextWidget(
                  text: buyText,
                  fontSize: 20.sp,
                  fontWeight: getFontWeight(context),
                  fontFamily: 'baloob',
                  strokeWidth: 2.w,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
