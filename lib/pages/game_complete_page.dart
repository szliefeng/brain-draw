import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:bestBrain/widgets/stroke_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_device_type/flutter_device_type.dart';
import 'package:provider/provider.dart';

class GameCompletePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        return false;
      },
      child: Scaffold(
          resizeToAvoidBottomPadding: false,
          backgroundColor: Color(0xfff1f1f1),
          body: SafeArea(
            child: Container(
              alignment: Alignment.center,
              child: Column(
                children: <Widget>[
                  SizedBox(height: 70),
                  Expanded(
                    flex: 1,
                    child: Container(
                      alignment: Alignment.center,
                      margin: EdgeInsets.symmetric(horizontal: 15),
                      child: AspectRatio(
                        aspectRatio: 330 / 240,
                        child: Stack(children: [
                          Positioned.fill(child: Image.asset(R.assetsImagesGameCompleteUnderDevelopment)),
                          Align(
                            alignment: Alignment.topCenter,
                            child: Container(
                              width: 176,
                              height: 60,
                              alignment: Alignment(0.0, -0.3),
                              decoration: BoxDecoration(
                                  image: DecorationImage(
                                image: AssetImage(R.assetsImagesGameCompleteUnderDevelopmentBg),
                              )),
                              child: Text(
                                S.of(context).underDevelopment,
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 15,
                                  fontWeight: getFontWeight(context),
                                  fontFamily: getFamilyName(context),
                                ),
                              ),
                            ),
                          )
                        ]),
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                  StrokeTextWidget(
                    text: S.of(context).passAll,
                    fontSize: 28,
                    strokeWidth: 1,
                    secondColor: Colors.black,
                    fontWeight: getFontWeight(context),
                    fontFamily: getFamilyName(context),
                  ),
                  Text(
                    S.of(context).game_complete_stay_tuned,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        fontWeight: getFontWeight(context),
                        fontFamily: getFamilyName(context),
                        fontSize: 19,
                        color: Colors.black),
                  ),
                  SizedBox(height: 50),
                  GestureDetector(
                    onTap: () async {
                      Provider.of<GlobalModel>(context, listen: false).tipChangeStr = "";
                      PageConfig.instance.startHomePage(context);
                    },
                    child: Container(
                      width: 259,
                      height: 64,
                      decoration:
                          BoxDecoration(image: DecorationImage(image: AssetImage(R.assetsImagesGameCompleteBackHome))),
                      alignment: Alignment(0.0,-0.2),
                      child: StrokeTextWidget(
                        text: S.of(context).backHome,
                        fontSize: 28,
                        fontWeight: getFontWeight(context),
                        fontFamily: getFamilyName(context),
                      ),
                    ),
                  ),
                  SizedBox(height: 14),
                  GestureDetector(
                    onTap: () async {
                      Provider.of<GlobalModel>(context, listen: false).tipChangeStr = "";
                      var sp = await SpUtil.instance;
                      sp.putInt(SharedPreferencesKeys.customsPass, 0);
                      PageConfig.instance.startGamePage(context, isStartHome: "true");
                    },
                    child: Container(
                      width: 259,
                      height: 64,
                      decoration: BoxDecoration(
                          image: DecorationImage(image: AssetImage(R.assetsImagesGameCompleteStartAgain))),
                      alignment: Alignment(0.0,-0.2),
                      child: StrokeTextWidget(
                        text: S.of(context).startAgain,
                        fontSize: 28,
                        fontWeight: getFontWeight(context),
                        fontFamily: getFamilyName(context),
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  SizedBox(height: Device.get().isTablet ? 100 : 50)
                ],
              ),
            ),
          )),
    );
  }
}
