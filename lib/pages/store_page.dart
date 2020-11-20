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
            children: <Widget>[
              Align(
                alignment: Alignment(0.0, 1.5),
                child: Image.asset(
                  R.assetsImagesStoreBottomBg,
                  height: MediaQuery.of(context).size.height * 0.4,
                  fit: BoxFit.cover,
                ),
              ),
              Align(
                alignment: Alignment.center,
                child: Container(
                    margin: EdgeInsets.only(top: 50.w),
                    padding: EdgeInsets.symmetric(horizontal: 4),
                    constraints: BoxConstraints(
                      maxWidth: 352.w * 1.1,
                      maxHeight: 582.w * 1.1,
                    ),
                    child: AspectRatio(
                      aspectRatio: 352 / 582,
                      child: Column(
                        children: [
                          Expanded(
                            flex: 1,
                            child: Stack(
                              children: [
                                Positioned.fill(
                                  child: Container(
                                    decoration: BoxDecoration(image: DecorationImage(image: AssetImage(R.assetsImagesStoreBg))),
                                    child: StoreWidget(
                                      padding: EdgeInsets.only(left: 38, right: 22, top: 65, bottom: 70),
                                    ),
                                  ),
                                ),
                                Align(
                                  alignment: Alignment.topCenter,
                                  child: FractionallySizedBox(
                                    heightFactor: 0.08,
                                    child: Align(
                                      alignment: Alignment(0, -0.2),
                                      child: Text(
                                        S.of(context).store,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 26.sp, color: Colors.black),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          InkWell(
                            splashColor: Colors.transparent,
                            highlightColor: Colors.transparent,
                            onTap: () {
                              Provider.of<PayModel>(context, listen: false).logic.restorePurchase();
                            },
                            child: Padding(
                              padding: EdgeInsets.all(5),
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
                      ),
                    )),
              ),
              StoreTopBar(
                onBack: () {
                  umengEvent(name: "store_page_close");
                  FeedbackUtil.click();
                  Navigator.of(context).pop();
                },
              ),
            ],
          ),
        ));
  }
}

class StoreWidget extends StatelessWidget {
  final EdgeInsetsGeometry padding;

  StoreWidget({this.padding});

  @override
  Widget build(BuildContext context) {
    return Consumer<PayModel>(
      builder: (context, model, child) => Padding(
        padding: padding,
        child: Column(
          children: <Widget>[
            SizedBox(
              height: 29.w,
            ),
            Expanded(
              flex: 1,
              child: Selector<AdMobModel, bool>(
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
            ),
            Expanded(
              flex: 1,
              child: Container(
                alignment: Alignment.center,
                child: _StoreItem(
                  bulbNum: "+10",
                  coinNum: "+100",
                  buyText: model.priceTip10.isEmpty ? S.of(context).buy : model.priceTip10,
                  buyImage: R.assetsImagesStoreBuy,
                  click: () {
                    FeedbackUtil.click();
                    model.logic.paySku(PayLogic.TIP_10);
                  },
                ),
              ),
            ),
            Expanded(
              flex: 1,
              child: Container(
                alignment: Alignment.center,
                child: _StoreItem(
                  bulbNum: "+20",
                  coinNum: "+200",
                  buyText: model.priceTip20.isEmpty ? S.of(context).buy : model.priceTip20,
                  buyImage: R.assetsImagesStoreBuy,
                  click: () {
                    FeedbackUtil.click();
                    model.logic.paySku(PayLogic.TIP_20);
                  },
                ),
              ),
            ),
            Expanded(
              flex: 1,
              child: Container(
                alignment: Alignment.center,
                child: _StoreItem(
                  bulbNum: "+40",
                  coinNum: "+400",
                  buyText: model.priceTip40.isEmpty ? S.of(context).buy : model.priceTip40,
                  buyImage: R.assetsImagesStoreBuy,
                  click: () {
                    FeedbackUtil.click();
                    model.logic.paySku(PayLogic.TIP_40);
                  },
                ),
              ),
            ),
            Selector<PayModel, bool>(
              selector: (context, model) => model.isPayRemoveAd,
              builder: (context, isPayRemoveAd, child) => Visibility(
                visible: !isPayRemoveAd,
                child: Expanded(
                  flex: 1,
                  child: Container(
                    alignment: Alignment.center,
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
              ),
            ),
            SizedBox(
              height: 29.w,
            )
          ],
        ),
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
    return Row(
      children: <Widget>[
        Expanded(
          flex: 3,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Image.asset(R.assetsImagesStoreLightPic, width: 31.w, height: 31.w, fit: BoxFit.contain),
              SizedBox(width: 2.w),
              Text(
                bulbNum,
                maxLines: 1,
                textAlign: TextAlign.left,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: 24.sp, color: Colors.black, fontFamily: 'baloob'),
              ),
            ],
          ),
        ),
        Expanded(
          flex: 4,
          child: Visibility(
            visible: coinNum != null,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Image.asset(R.assetsImagesStoreCoinPic, width: 31.w, height: 31.w, fit: BoxFit.contain),
                SizedBox(width: 2.w),
                Text(
                  coinNum ?? "",
                  maxLines: 1,
                  textAlign: TextAlign.left,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 24.sp, color: Colors.black, fontFamily: 'baloob'),
                ),
              ],
            ),
          ),
        ),
        Expanded(
          flex: 4,
          child: GestureDetector(
            onTap: click,
            child: Container(
              width: 116.w,
              height: isReward ? 53.w : 56.w,
              decoration: BoxDecoration(image: DecorationImage(image: AssetImage(buyImage))),
              alignment: isReward ? Alignment.center : Alignment(0.0, 0.3),
              child: isReward
                  ? StrokeTextWidget(
                      text: buyText,
                      fontSize: 20.sp,
                      fontWeight: getFontWeight(context),
                      fontFamily: 'baloob',
                      strokeWidth: 4,
                    )
                  : Text(
                      S.of(context).loading,
                      style: TextStyle(color: Colors.black, fontSize: 16.sp, fontWeight: getFontWeight(context), fontFamily: 'baloob'),
                    ),
            ),
          ),
        ),
      ],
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
    return Row(
      children: <Widget>[
        Flexible(
          child: Row(
            children: <Widget>[
              Image.asset(R.assetsImagesStoreRemoveAd, width: 45.w, height: 45.w, fit: BoxFit.contain),
              SizedBox(width: 4.w),
              Expanded(
                flex: 1,
                child: Text(
                  S.of(context).noAds,
                  maxLines: 1,
                  textAlign: TextAlign.left,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 24.sp, color: Colors.black, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
        GestureDetector(
          onTap: click,
          child: Container(
            width: 116.w,
            height: 53.w,
            decoration: BoxDecoration(image: DecorationImage(image: AssetImage(buyImage))),
            alignment: Alignment.center,
            child: StrokeTextWidget(
              text: buyText,
              fontSize: 20.sp,
              fontWeight: getFontWeight(context),
              fontFamily: 'baloob',
              strokeWidth: 4.w,
            ),
          ),
        ),
      ],
    );
  }
}
