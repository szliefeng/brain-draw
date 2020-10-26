import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/ad/ad_proxy.dart';
import 'package:bestBrain/model/logic/pay_logic.dart';
import 'package:bestBrain/model/provider/admob_model.dart';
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
                    padding: EdgeInsets.symmetric(horizontal: 4),
                    constraints: BoxConstraints(
                      maxWidth: 352 * 1.1,
                      maxHeight: 582 * 1.1,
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
                                    decoration:
                                        BoxDecoration(image: DecorationImage(image: AssetImage(R.assetsImagesStoreBg))),
                                    child: StoreWidget(
                                      padding: EdgeInsets.only(left: 32, right: 26, top: 65, bottom: 70),
                                    ),
                                  ),
                                ),
                                Align(
                                  alignment: Alignment.topCenter,
                                  child: SizedBox(
                                    width: 100,
                                    child: Text(
                                      S.of(context).store,
                                      maxLines: 1,
                                      textAlign: TextAlign.center,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                          fontWeight: getFontWeight(context),
                                          fontFamily: getFamilyName(context),
                                          fontSize: 26,
                                          color: Colors.black),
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
                                  fontSize: 14,
                                  fontWeight: getFontWeight(context),
                                  decorationColor: Colors.black,
                                  fontFamily: getFamilyName(context),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    )),
              ),
              CommonTopBar(onBack: (){
                umengEvent(name: "store_page_close");
                FeedbackUtil.click();
                Navigator.of(context).pop();
              },enableClick: false,),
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
              height: 29,
            ),
            Expanded(
              flex: 1,
              child: Container(
                alignment: Alignment.center,
                child: Selector<AdMobModel, bool>(
                  selector: (context, model) => model.isRewarded,
                  builder: (context, isReward, child) => _StoreItem(
                    bulbNum: "x1",
                    coinNum: "x50",
                    buyText: "",
                    buyImage: isReward ? R.assetsImagesStoreAdFree : R.assetsImagesStoreAdNotLoadingBg,
                    isReward: isReward,
                    click: () async {
                      FeedbackUtil.click();
                      var bool = await showRewarded(context);
                      if (bool) {
                        umengEvent(name: "click_store_tip_1");
                        FlutterUmplus.bonus(1.0, UmengFlag.rewardItem);
                        Provider.of<PlayerModel>(context, listen: false).logic.add(light: 1,coin: 50);
                        Navigator.of(context).pop();
                      }
                    },
                  ),
                ),
              ),
            ),
            Expanded(
              flex: 1,
              child: Container(
                alignment: Alignment.center,
                child: _StoreItem(
                  bulbNum: "x10",
                  coinNum: "x100",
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
                  bulbNum: "x20",
                  coinNum: "x200",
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
                  bulbNum: "x40",
                  coinNum: "x400",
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
              height: 29,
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

  const _StoreItem({this.bulbNum,this.coinNum, this.buyText, this.buyImage, this.click, this.isReward = true});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Image.asset(R.assetsImagesStoreLightPic, width: 31, height: 31, fit: BoxFit.contain),
        SizedBox(width: 2),
        Text(
          bulbNum,
          maxLines: 1,
          textAlign: TextAlign.left,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(fontSize: 24, color: Colors.black, fontFamily: getFamilyName(context)),
        ),
        SizedBox(width: 10),
        Image.asset(R.assetsImagesStoreCoinPic, width: 31, height: 31, fit: BoxFit.contain),
        SizedBox(width: 2),
        Text(
          coinNum,
          maxLines: 1,
          textAlign: TextAlign.left,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(fontSize: 24, color: Colors.black, fontFamily: getFamilyName(context)),
        ),
        Spacer(),
        GestureDetector(
          onTap: click,
          child: Container(
            width: 116,
            height: isReward ? 53 : 56,
            decoration: BoxDecoration(image: DecorationImage(image: AssetImage(buyImage))),
            alignment: isReward ? Alignment.center : Alignment(0.0, 0.3),
            child: isReward
                ? StrokeTextWidget(
                    text: buyText,
                    fontSize: 20,
                    fontWeight: getFontWeight(context),
                    fontFamily: getFamilyName(context),
                    strokeWidth: 4,
                  )
                : Text(
                    S.of(context).loading,
                    style: TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                        fontWeight: getFontWeight(context),
                        fontFamily: getFamilyName(context)),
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
        Image.asset(R.assetsImagesStoreRemoveAd, width: 45, height: 45, fit: BoxFit.contain),
        SizedBox(width: 4),
        Expanded(
          flex: 1,
          child: Text(
            S.of(context).noAds,
            maxLines: 1,
            textAlign: TextAlign.left,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: 24, color: Colors.black, fontFamily: getFamilyName(context)),
          ),
        ),
        SizedBox(width: 4),
        GestureDetector(
          onTap: click,
          child: Container(
            width: 116,
            height: 53,
            decoration: BoxDecoration(image: DecorationImage(image: AssetImage(buyImage))),
            alignment: Alignment.center,
            child: StrokeTextWidget(
              text: buyText,
              fontSize: 20,
              fontWeight: getFontWeight(context),
              fontFamily: getFamilyName(context),
              strokeWidth: 4,
            ),
          ),
        ),
      ],
    );
  }
}
