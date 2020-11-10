import 'dart:ui';

import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/dialog/base_dialog.dart';
import 'package:bestBrain/dialog/show_scale_rebound_dialog.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/feedback_util.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:bestBrain/widgets/clipper_shape_border.dart';
import 'package:bestBrain/widgets/stroke_text_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:native_color/native_color.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/size_extension.dart';

Future showLightConvertCoinDialog(BuildContext context, int light, int coin) {
  umengEvent(name: 'show_light_convert_coin_dialog');

  // WillPopScope  ;  onWillPop: () async => false  ; 禁止返回键关闭dialog
  return showScaleReboundDialog(
    routeName: "dialog_light_convert_coin",
    context: context,
    builder: (context) => WillPopScope(
      child: _LightConvertCoinDialog(light, coin),
      onWillPop: () async => false,
    ),
  );
}

const String _clipPathBg =
    "M42.82,0H214.18c24.51,0,62.61,3.49,91.73,3.49C378.26,3.49,448.41,0,507.05,0h83.41c24.71-3.47,34.93,16.41,34.93,36.65,0,0,.53,59.44-3.92,103.62-5.48,67.52,6.14,139.58,3.92,172.63.42,63.68-7,132.57.51,202.37,0,37.31-.71,118.38-1.65,210.66-.39,37.61,2.09,88.32,1.65,127.86-.39,35.21-3.68,59.28-4.06,92.78-.46,40,4.45,82.88,4.06,115.51-.23,19.41-2.51,36.47-2.73,51.07-.48,33.66,1.19,52.69,1.19,52.69,0,20.24-20.77,36.65-40.07,36.65,0,0-97.72,7-211.56-3.11-99.36-6.54-190.54-.57-218.15,3.11-58.87,7.84-117.92,0-117.92,0-19.3,0-34.94-16.41-34.94-36.65,0,0,.06-54.62.34-133.41.12-33.28-2.6-69.72-2.39-109.2.11-21.63,3.11-45,3.25-67.64.23-35-1.56-70.63-1.23-105.7.11-12.63,2.3-25.48,2.43-38.12,1-93.64,2.39-175.71,4.35-214.52C16,459.88,8.76,217,7.89,197.06c-1.66-37.88,4.75-66,4.75-94.25S7.89,36.65,7.89,36.65C7.89,16.41,23.53,0,42.82,0Z";

class _LightConvertCoinDialog extends StatelessWidget {
  final int light;
  final int coin;

  _LightConvertCoinDialog(this.light, this.coin);

  @override
  Widget build(BuildContext context) {
    return BaseDialog(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
        child: Container(
          alignment: Alignment(0.0, -0.1),
          padding: EdgeInsets.only(left: 30.w, right: 25.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                constraints: BoxConstraints(maxWidth: 306.w * 1.1, maxHeight: 348.w * 1.1),
                child: AspectRatio(
                  aspectRatio: 306 / 348,
                  child: Material(
                    color: Colors.white,
                    clipBehavior: Clip.antiAlias,
                    shape: ClipperShapeBorder(_clipPathBg, Size(626, 1206), borderWidth: 4.w),
                    child: Container(
                      alignment: Alignment(0, -0.3),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: <Widget>[
                              Container(
                                width: 120.w,
                                height: 60.w,
                                alignment: Alignment.center,
                                child: Text(
                                  '$light',
                                  style: TextStyle(fontSize: 31.sp, fontWeight: FontWeight.bold),
                                ),
                              ),
                              Container(
                                width: 120.w,
                                height: 60.w,
                                alignment: Alignment.center,
                                child: Text(
                                  '$coin',
                                  style: TextStyle(fontSize: 31.sp, fontWeight: FontWeight.bold),
                                ),
                              ),
                            ],
                          ),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: <Widget>[
                              Image.asset(
                                R.assetsImagesIcLightConvertCoinLight,
                                width: 78.w,
                              ),
                              SizedBox(width: 6.w),
                              Image.asset(
                                R.assetsImagesIcLightConvertCoinConvert,
                                width: 32.w,
                              ),
                              SizedBox(width: 6.w),
                              Image.asset(
                                R.assetsImagesIcLightConvertCoinCoin,
                                width: 78.w,
                              ),
                            ],
                          ),
                          SizedBox(height: 40.w),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 40.w),
                            child: RichText(
                              text: TextSpan(children: [
                                TextSpan(text: S.of(context).the_conversion),
                                TextSpan(text: ' 1:100 ', style: TextStyle(color: HexColor('#FFA742'))),
                                TextSpan(text: S.of(context).and_an_additional),
                                TextSpan(text: ' 5% ', style: TextStyle(color: HexColor('#FFA742'))),
                                TextSpan(text: S.of(context).of_gold_coins),
                              ], style: TextStyle(color: Colors.black, fontSize: 16.sp, fontWeight: FontWeight.bold)),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 18.w),
              GestureDetector(
                onTap: () async {
                  FeedbackUtil.click();
                  umengEvent(name: "dialog_light_convert_coin_ok");
                  Navigator.pop(context, true);
                },
                child: Container(
                  width: 140.w,
                  height: 56.w,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(R.assetsImagesSignInSuccessGoPlay),
                      )),
                  child: StrokeTextWidget(
                    text: S.of(context).OK,
                    fontWeight: getFontWeight(context),
                    fontFamily: getFamilyName(context),
                    strokeWidth: 4.w,
                    fontSize: 22.sp,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
