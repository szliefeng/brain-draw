import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/dialog/remove_ad_dialog.dart';
import 'package:bestBrain/dialog/setting_dialog.dart';
import 'package:bestBrain/model/provider/pay_model.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/widgets/click_scale_widget.dart';
import 'package:bestBrain/widgets/hand_tip_widget.dart';
import 'package:bestBrain/widgets/home_ad.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    Provider.of<PayModel>(context, listen: false).setContext(context);

    return Scaffold(
      resizeToAvoidBottomPadding: false,
      backgroundColor: Color(0xfff1f1f1),
      body: SafeArea(
        top: false,
        child: Stack(
          children: [
            Positioned.fill(child: Image.asset(R.assetsImagesHomeBg)),
            Positioned(
              left: 16,
              top: 16,
              child: ClickScaleWidget(
                  onTap: () {
                    showSettingDialog(context);
                  },
                  scale: 0.9,
                  width: 44,
                  height: 44,
                  child: Image.asset(R.assetsImagesHomeSetting)),
            ),
            Positioned(
              right: 16,
              top: 16,
              child: ClickScaleWidget(
                  onTap: () {
                    showRemoveAdDialog(context);
                  },
                  width: 44,
                  height: 44,
                  scale: 0.9,
                  child: Image.asset(R.assetsImagesHomeRemoveAd)),
            ),
            Align(
              alignment: Alignment(0.0, 0.70),
              child: ClickScaleWidget(
                  onTap: () {
                    PageConfig.instance.startGamePage(context);
                  },
                  width: 220,
                  height: 85,
                  scale: 0.9,
                  child: Image.asset(R.assetsImagesHomePlay)),
            ),
            Align(
              alignment: Alignment(0.55, 0.77),
              child: HandTipWidget(),
            ),
            Align(
              alignment: Alignment(0.9, 0.1),
              child: HomeAd(),
            )
          ],
        ),
      ),
    );
  }
}
