import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/dialog/remove_ad_dialog.dart';
import 'package:bestBrain/dialog/setting_dialog.dart';
import 'package:bestBrain/model/provider/pay_model.dart';
import 'package:bestBrain/r.dart';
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
      backgroundColor: Color(0xfff1f1f1),
      body: Stack(
        children: [
          Positioned.fill(child: Image.asset(R.assetsImagesHomeBg)),
          Positioned(
            left: 16,
            top: 16,
            child: GestureDetector(
                onTap: () {
                  showSettingDialog(context);
                },
                child: Image.asset(R.assetsImagesHomeSetting, width: 44, height: 44)),
          ),
          Positioned(
            right: 16,
            top: 16,
            child: GestureDetector(
                onTap: (){
                  showRemoveAdDialog(context);
                },
                child: Image.asset(R.assetsImagesHomeRemoveAd, width: 44, height: 44)),
          ),
          Align(
            alignment: Alignment(0.0, 0.8),
            child: GestureDetector(
                onTap: () {
                  PageConfig.instance.startGamePage(context);
                },
                child: Image.asset(R.assetsImagesHomePlay, width: 220, height: 85)),
          )
        ],
      ),
      floatingActionButton: RaisedButton(
        onPressed: () {
          PageConfig.instance.startTestPage(context);
        },
        child: Text("Test"),
      ),
    );
  }
}
