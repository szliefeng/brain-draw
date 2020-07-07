import 'package:bestBrain/model/ad/ad_proxy.dart';
import 'package:bestBrain/model/logic/pay_logic.dart';
import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/model/provider/pay_model.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/music_play_util.dart';
import 'package:bestBrain/widgets/click_scale_widget.dart';
import 'package:bestBrain/widgets/stroke_text_widget.dart';
import 'package:flutter/material.dart';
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
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: Image.asset(R.assetsImagesStoreTopBg, height: 60, fit: BoxFit.cover),
              ),
              Positioned(
                top: 10,
                left: 2,
                child: ClickScaleWidget(
                    onTap: () {
                      umengEvent(name: "store_page_close");
                      MusicPlayUtil.playButtonMusic(context);
                      Navigator.of(context).pop();
                    },
                    width: 44,
                    height: 44,
                    scale: 0.9,
                    child: Image.asset(R.assetsImagesStoreBack, fit: BoxFit.contain)),
              ),
              Align(
                alignment: Alignment.topCenter,
                child: Padding(
                  padding: EdgeInsets.only(top: 14),
                  child: Image.asset(R.assetsImagesStoreTitle, width: 132, height: 52, fit: BoxFit.contain),
                ),
              ),
              Align(
                alignment: Alignment.center,
                child: Container(
                    constraints: BoxConstraints(
                      maxWidth: 337,
                      maxHeight: 414,
                    ),
                    decoration: BoxDecoration(image: DecorationImage(image: AssetImage(R.assetsImagesStoreBg))),
                    child: AspectRatio(
                        aspectRatio: 337 / 414,
                        child: StoreWidget(
                          padding: EdgeInsets.only(left: 24, right: 18),
                        ))),
              )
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
                child: StoreItem(
                  leftImage: R.assetsImagesStoreLightBulb,
                  text: "x1",
                  buyText: "",
                  buyImage: R.assetsImagesStoreAdFree,
                  click: () async {
                    umengEvent(name: "click_store_tip_1");
                    MusicPlayUtil.playButtonMusic(context);
                    var bool = await showRewarded(context);
                    if (bool) {
                      Provider.of<GlobalModel>(context, listen: false).logic.increaseTipCount(1);
                      Navigator.of(context).pop();
                    }
                  },
                ),
              ),
            ),
            Expanded(
              flex: 1,
              child: Container(
                alignment: Alignment.center,
                child: StoreItem(
                  leftImage: R.assetsImagesStoreLightBulb,
                  text: "x10",
                  buyText: model.priceTip10.isEmpty ? "BUY" : model.priceTip10,
                  buyImage: R.assetsImagesStoreBuy,
                  click: () {
                    umengEvent(name: "click_store_tip_10");
                    MusicPlayUtil.playButtonMusic(context);
                    model.logic.paySku(PayLogic.TIP_10);
                  },
                ),
              ),
            ),
            Expanded(
              flex: 1,
              child: Container(
                alignment: Alignment.center,
                child: StoreItem(
                  leftImage: R.assetsImagesStoreLightBulb,
                  text: "x20",
                  buyText: model.priceTip20.isEmpty ? "BUY" : model.priceTip20,
                  buyImage: R.assetsImagesStoreBuy,
                  click: () {
                    umengEvent(name: "click_store_tip_20");
                    MusicPlayUtil.playButtonMusic(context);
                    model.logic.paySku(PayLogic.TIP_20);
                  },
                ),
              ),
            ),
            Expanded(
              flex: 1,
              child: Container(
                alignment: Alignment.center,
                child: StoreItem(
                  leftImage: R.assetsImagesStoreLightBulb,
                  text: "x40",
                  buyText: model.priceTip40.isEmpty ? "BUY" : model.priceTip40,
                  buyImage: R.assetsImagesStoreBuy,
                  click: () {
                    umengEvent(name: "click_store_tip_40");
                    MusicPlayUtil.playButtonMusic(context);
                    model.logic.paySku(PayLogic.TIP_40);
                  },
                ),
              ),
            ),
            Expanded(
              flex: 1,
              child: Container(
                alignment: Alignment.center,
                child: StoreItem(
                  leftImage: R.assetsImagesStoreRemoveAd,
                  text: "No ads",
                  buyText: model.priceRemoveAd.isEmpty ? "BUY" : model.priceRemoveAd,
                  buyImage: R.assetsImagesStoreBuy,
                  click: () {
                    umengEvent(name: "click_store_remove_ad");
                    MusicPlayUtil.playButtonMusic(context);
                    model.logic.paySku(PayLogic.SKU_REMOVE_AD);
                  },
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

class StoreItem extends StatefulWidget {
  final String leftImage;

  final String text;

  final String buyText;

  final String buyImage;

  final VoidCallback click;

  StoreItem({this.leftImage, this.text, this.buyText, this.buyImage, this.click});

  @override
  _StoreItemState createState() => _StoreItemState();
}

class _StoreItemState extends State<StoreItem> {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Image.asset(widget.leftImage, width: 45, height: 45, fit: BoxFit.contain),
        SizedBox(width: 4),
        Text(
          widget.text,
          style: TextStyle(fontSize: 24, color: Colors.black, fontFamily: "baloob"),
        ),
        Spacer(),
        GestureDetector(
          onTap: widget.click,
          child: Container(
            width: 116,
            height: 53,
            decoration: BoxDecoration(image: DecorationImage(image: AssetImage(widget.buyImage))),
            alignment: Alignment.center,
            child: StrokeTextWidget(
              text: widget.buyText,
              fontSize: 20,
              fontFamily: "baloob",
              strokeWidth: 4,
            ),
          ),
        ),
      ],
    );
  }
}
