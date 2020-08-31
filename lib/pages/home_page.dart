import 'package:bestBrain/config/build_config.dart';
import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/model/provider/admob_model.dart';
import 'package:bestBrain/model/provider/pay_model.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/pages/home_page/home_bottom_bar.dart';
import 'package:bestBrain/pages/home_page/home_center_list.dart';
import 'package:bestBrain/pages/home_page/home_top_bar.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/firebase_message_helper.dart';
import 'package:bestBrain/widgets/double_back_to_close_app.dart';
import 'package:bestBrain/widgets/tmp_admob_banner.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    umengEvent(name: "enter_home_page");

    ///初始化firebase通知
    FirebaseMessageHelper.instance;
  }

  @override
  Widget build(BuildContext context) {
    Provider.of<PayModel>(context, listen: false).bindContext(context);
    Provider.of<AdMobModel>(context, listen: false).setContext(context);

    return DoubleBackToCloseApp(
      child: Scaffold(resizeToAvoidBottomPadding: false, backgroundColor: Color(0xffffffff), body: _HomePage2()),
    );
  }
}

class _HomePage2 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: <Widget>[
        Positioned.fill(child: Image.asset(R.assetsImagesSignInBg, fit: BoxFit.cover)),
        Column(
          children: [
            Expanded(
              child: Stack(
                children: [
                  Align(
                    alignment: Alignment.topCenter,
                    child: HomeTopBar(),
                  ),
                  Positioned(
                    top: 64,
                    left: 0,
                    right: 0,
                    bottom: 0,
                    child: HomeCenterList(),
                  ),
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: HomeBottomBar(),
                  ),
                  if (!isRelease)
                    Align(
                      alignment: Alignment.centerLeft,
                      child: RaisedButton(
                        onPressed: () {
                          PageConfig.instance.startTestPage(context);
                        },
                        child: Text("Test"),
                      ),
                    )
                ],
              ),
            ),
            TmpAdMobBanner(),
          ],
        ),
      ],
    );
  }
}
