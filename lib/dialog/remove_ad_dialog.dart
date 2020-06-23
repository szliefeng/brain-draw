import 'package:bestBrain/dialog/show_anim_dialog.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/logic/pay_logic.dart';
import 'package:bestBrain/model/provider/pay_model.dart';
import 'package:bestBrain/r.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

Future showRemoveAdDialog(BuildContext context) async {
  // WillPopScope  ;  onWillPop: () async => false  ; 禁止返回键关闭dialog
  return showAnimDialog(
    animType: DialogAnimType.scale,
    context: context,
    builder: (context) => WillPopScope(
      child: _RemoveAdDialog(),
      onWillPop: () async => true,
    ),
  );
}

class _RemoveAdDialog extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.transparent,
        body: Container(
            alignment: Alignment(0.0, -0.1),
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 14),
              child: AspectRatio(
                aspectRatio: 326 / 396,
                child: Stack(
                  children: [
                    Positioned.fill(
                        child: Image.asset(
                      R.assetsImagesRemoveAdBg,
                      fit: BoxFit.contain,
                    )),
                    Align(
                      alignment: Alignment(0.85, -0.92),
                      child: GestureDetector(
                          onTap: () {
                            Navigator.of(context).pop();
                          },
                          child: Image.asset(R.assetsImagesRemoveAdClose, width: 27, height: 27)),
                    ),
                    Positioned(
                      left: 0,
                      right: 0,
                      top: 33,
                      bottom: 33,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            S.of(context).remove_ads,
                            style: TextStyle(fontSize: 24, color: Colors.black, fontFamily: "baloob"),
                          ),
                          SizedBox(height: 12),
                          Expanded(
                            flex: 1,
                            child: Image.asset(R.assetsImagesRemoveAdTrash),
                          ),
                          SizedBox(
                            height: 23,
                          ),
                          GestureDetector(
                            onTap: () async {
                              await Provider.of<PayModel>(context, listen: false).logic.paySku(PayLogic.SKU_REMOVE_AD);
                              Navigator.of(context).pop();
                            },
                            child: Container(
                              width: 200,
                              height: 77,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                  image: DecorationImage(image: AssetImage(R.assetsImagesRemoveAdPriceBg))),
                              child: Selector<PayModel, String>(
                                selector: (context, model) => model.priceRemoveAd,
                                builder: (context, priceAd, child) => Stack(
                                  children: <Widget>[
                                    // Stroked text as border.
                                    Text(
                                      S.of(context).vip_remove_ad(priceAd),
                                      style: TextStyle(
                                        fontSize: 24,
                                        fontFamily: "baloob",
                                        foreground: Paint()
                                          ..style = PaintingStyle.stroke
                                          ..strokeWidth = 2
                                          ..color = Color(0xff000000),
                                      ),
                                    ),
                                    Text(
                                      S.of(context).vip_remove_ad(priceAd),
                                      style: TextStyle(
                                        fontSize: 24,
                                        fontFamily: "baloob",
                                        color: Color(0xffffffff),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            )));
  }
}
