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
import 'package:bestBrain/utils/tablet_size_extension.dart';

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
                top: 49.tws_1_5 + 4.tws_1_5,
                bottom: bottomAdHeight + 5.tws_1_5,
                child: Center(
                  child: Container(
                      width: 339.tws_1_5,
                      height: 478.tws_1_5 + 22.tws_1_5,
                      child: Column(
                        children: [
                          Expanded(
                            child: Stack(
                              children: [
                                Positioned.fill(child: Image.asset(R.assetsImagesStoreBg)),
                                Positioned(
                                  left: 20.tws_1_5,
                                  right: 22.tws_1_5,
                                  top: 25.tws_1_5,
                                  bottom: 102.tws_1_5,
                                  child: Container(alignment: Alignment.center, child: StoreWidget()),
                                ),
                                Positioned(
                                  left: 0,
                                  right: 0,
                                  top: 0,
                                  child: Transform.translate(
                                    offset: Offset(0.0, -20.tws_1_5),
                                    child: Container(
                                      height: 40.tws_1_5,
                                      width: 131.tws_1_5,
                                      alignment: Alignment.center,
                                      decoration: BoxDecoration(
                                          image: DecorationImage(image: AssetImage(R.assetsImagesStoreTopTitleBg))),
                                      child: Text(
                                        S.of(context).store,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style:
                                            TextStyle(fontWeight: FontWeight.w900, fontSize: 24.sp_1_5, color: Colors.black),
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
                              umengEvent(name: 'vip_restore_purchase');
                              Provider.of<PayModel>(context, listen: false).logic.restorePurchase();
                            },
                            child: Container(
                              height: 22.tws_1_5,
                              alignment: Alignment.center,
                              child: Text(
                                S.of(context).restore_purchase,
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 14.sp_1_5,
                                  fontWeight: FontWeight.bold,
                                  decorationColor: Colors.black,
                                ),
                              ),
                            ),
                          ),
                        ],
                      )),
                ),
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
    final double intervalHeight = 13.tws_1_5;

    return Consumer<PayModel>(
      builder: (context, model, child) => Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Row(
              children: [
                Expanded(
                  child: _RewardItem(
                    num: "+1",
                    type: 1,
                    click: () async {
                      FeedbackUtil.click();
                      var globalModel = Provider.of<GlobalModel>(context, listen: false);
                      var gameMode;
                      if (globalModel.isGameToStore) {
                        gameMode = globalModel.curPlayGameMode;
                      } else {
                        gameMode = storeRewarded;
                      }

                      var bool = await showRewarded(context, '道具_商店页面激励广告奖励灯泡', gameMode: gameMode);
                      if (bool) {
                        umengEvent(name: "click_store_tip_1", label: "gameMode:${gameMode}");
                        FlutterUmplus.bonus(1.0, UmengFlag.rewardItem);
                        Provider.of<PlayerModel>(context, listen: false).logic.addLight(1, method: '商店观看激励广告');
                        showRewardSuccessDialog(context, light: 1, type: TYPE_STORE);
                      }
                    },
                  ),
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: _RewardItem(
                    num: "+20",
                    type: 2,
                    click: () async {
                      FeedbackUtil.click();
                      var globalModel = Provider.of<GlobalModel>(context, listen: false);
                      var gameMode;
                      if (globalModel.isGameToStore) {
                        gameMode = globalModel.curPlayGameMode;
                      } else {
                        gameMode = storeRewarded;
                      }

                      var bool = await showRewarded(context, '道具_商店页面激励广告奖励金币', gameMode: gameMode);
                      if (bool) {
                        umengEvent(name: "click_store_coin_20", label: "gameMode:${gameMode}");
                        Provider.of<PlayerModel>(context, listen: false).logic.addCoin(20, method: '商店观看激励广告');
                        showRewardSuccessDialog(context, coin: 20, type: TYPE_STORE);
                      }
                    },
                  ),
                ),
              ],
          ),
          SizedBox(height: intervalHeight),
          _StoreItem(
            bulbNum: "+10",
            coinNum: "+100",
            buyText: model.priceTip10.isEmpty ? 'BUY' : model.priceTip10,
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
            buyText: model.priceTip20.isEmpty ? 'BUY' : model.priceTip20,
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
            buyText: model.priceTip40.isEmpty ? 'BUY' : model.priceTip40,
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
                buyText: model.priceRemoveAd.isEmpty ? 'BUY' : model.priceRemoveAd,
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
      height: 56.tws_1_5,
      child: Row(
        children: <Widget>[
          Expanded(
            flex: 5,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Image.asset(R.assetsImagesStoreLightPic, width: 31.tws_1_5, height: 31.tws_1_5, fit: BoxFit.contain),
                Expanded(
                  child: Text(
                    bulbNum,
                    maxLines: 1,
                    textAlign: TextAlign.left,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 18.sp_1_5, color: Colors.black, fontFamily: 'baloob'),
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
                  Image.asset(R.assetsImagesStoreCoinPic, width: 31.tws_1_5, height: 31.tws_1_5, fit: BoxFit.contain),
                  Expanded(
                    child: Text(
                      coinNum ?? "",
                      maxLines: 1,
                      textAlign: TextAlign.left,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 18.sp_1_5, color: Colors.black, fontFamily: 'baloob'),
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
                height: isReward ? 53.tws_1_5 : 56.tws_1_5,
                decoration: BoxDecoration(image: DecorationImage(image: AssetImage(buyImage))),
                alignment: isReward ? Alignment.center : Alignment(0.0, 0.3),
                child: isReward
                    ? StrokeTextWidget(
                        text: buyText,
                        fontSize: 18.sp_1_5,
                        fontWeight: getFontWeight(context),
                        fontFamily: 'baloob',
                        strokeWidth: 2.tws_1_5,
                      )
                    : Text(
                        S.of(context).loading,
                        maxLines: 1,
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 16.sp_1_5,
                            fontWeight: getFontWeight(context),
                            fontFamily: 'baloob'),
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
      height: 56.tws_1_5,
      child: Row(
        children: <Widget>[
          Expanded(
            flex: 13,
            child: Row(
              children: <Widget>[
                ConstrainedBox(
                    constraints: BoxConstraints(maxHeight: 45.tws_1_5, maxWidth: 45.tws_1_5),
                    child: Image.asset(R.assetsImagesStoreRemoveAd, fit: BoxFit.contain)),
                SizedBox(width: 4.tws_1_5),
                Expanded(
                  flex: 1,
                  child: Text(
                    S.of(context).noAds,
                    maxLines: 1,
                    textAlign: TextAlign.left,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 24.sp_1_5, color: Colors.black, fontWeight: FontWeight.bold),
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
                height: 56.tws_1_5,
                decoration: BoxDecoration(image: DecorationImage(image: AssetImage(buyImage))),
                alignment: Alignment.center,
                child: StrokeTextWidget(
                  text: buyText,
                  fontSize: 18.sp_1_5,
                  fontWeight: getFontWeight(context),
                  fontFamily: 'baloob',
                  strokeWidth: 2.tws_1_5,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RewardItem extends StatelessWidget {
  final String num;

  final int type;

  final VoidCallback click;

  const _RewardItem({this.num, this.type = 1, this.click});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 41.tws_1_5,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: <Widget>[
          Image.asset(type == 1 ? R.assetsImagesStoreLightPic : R.assetsImagesStoreCoinPic, width: 31.tws_1_5, height: 31.tws_1_5, fit: BoxFit.contain),
          Text(
            num,
            style: TextStyle(fontSize: 18.sp_1_5, color: Colors.black, fontFamily: 'baloob'),
          ),
          Expanded(
            child: Selector<AdMobModel, bool>(
              selector: (_, model) => model.isRewarded,
              builder: (_, isReward, child) => GestureDetector(
                onTap: () {
                  if (!isReward) return;
                  click?.call();
                },
                child: Container(
                  decoration: BoxDecoration(image: DecorationImage(image: AssetImage(isReward ? R.assetsImagesStoreAdFree : R.assetsImagesStoreAdNotLoadingBg,))),
                  alignment: Alignment(0.0, 0.3),
                  child: isReward
                      ? StrokeTextWidget(
                    text: S.of(context).get,
                    fontSize: 18.sp_1_5,
                    fontWeight: getFontWeight(context),
                    fontFamily: 'baloob',
                    strokeWidth: 2.tws_1_5,
                  )
                      : Text(
                    S.of(context).loading,
                    maxLines: 1,
                    style: TextStyle(
                        color: Colors.black,
                        fontSize: 16.sp_1_5,
                        fontWeight: getFontWeight(context),
                        fontFamily: 'baloob'),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
