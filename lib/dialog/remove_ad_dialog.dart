import 'dart:ui';

import 'package:bestBrain/dialog/show_anim_dialog.dart';
import 'package:bestBrain/dialog/show_scale_rebound_dialog.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/logic/pay_logic.dart';
import 'package:bestBrain/model/provider/pay_model.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/music_play_util.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:bestBrain/widgets/stroke_text_widget.dart';
import 'package:bestBrain/widgets/vip_lifecycle.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

Future showRemoveAdDialog(BuildContext context) async {
  // WillPopScope  ;  onWillPop: () async => false  ; 禁止返回键关闭dialog
  return showScaleReboundDialog(
    routeName: "dialog_remove_ad",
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
    return VipLifecycle(
      child: Scaffold(
          backgroundColor: Colors.transparent,
          body: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 7, sigmaY: 7),
            child: Container(
                alignment: Alignment(0.0, -0.1),
                padding: EdgeInsets.symmetric(horizontal: 14),
                child: Container(
                  constraints: BoxConstraints(maxWidth: 326 * 1.1, maxHeight: 396 * 1.1),
                  child: AspectRatio(
                    aspectRatio: 326 / 396,
                    child: Stack(
                      children: [
                        Positioned.fill(
                          child: Image.asset(
                            R.assetsImagesRemoveAdBg,
                            fit: BoxFit.contain,
                          ),
                        ),
                        Positioned(
                          left: 0,
                          right: 0,
                          top: 33,
                          bottom: 33,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                width: 260,
                                alignment: Alignment.center,
                                child: Text(
                                  S.of(context).remove_ads,
                                  textAlign: TextAlign.center,
                                  maxLines: 1,
                                  overflow: TextOverflow.visible,
                                  style: TextStyle(
                                      fontSize: 24,
                                      color: Colors.black,
                                      fontWeight: getFontWeight(context),
                                      fontFamily: getFamilyName(context)),
                                ),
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
                                  umengEvent(name: "click_remove_ad");
                                  MusicPlayUtil.playButtonMusic(context);
                                  Provider.of<PayModel>(context, listen: false)
                                      .logic
                                      .paySku(PayLogic.SKU_REMOVE_AD);
                                },
                                child: Container(
                                  width: 200,
                                  height: 77,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                      image: DecorationImage(image: AssetImage(R.assetsImagesRatingDialogGoNow))),
                                  child: Selector<PayModel, String>(
                                    selector: (context, model) => model.priceRemoveAd,
                                    builder: (context, priceAd, child) => StrokeTextWidget(
                                      text: S.of(context).vip_remove_ad(priceAd),
                                      fontSize: 24,
                                      fontWeight: getFontWeight(context),
                                      fontFamily: getFamilyName(context),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Align(
                          alignment: Alignment(0.85, -0.92),
                          child: GestureDetector(
                              onTap: () {
                                umengEvent(name: "close_remove_ad");
                                MusicPlayUtil.playButtonMusic(context);
                                Navigator.of(context).pop();
                              },
                              child: Padding(
                                  padding: EdgeInsets.all(5),
                                  child: Image.asset(R.assetsImagesRemoveAdClose, width: 27, height: 27))),
                        ),
                      ],
                    ),
                  ),
                )),
          )),
    );
  }
}
