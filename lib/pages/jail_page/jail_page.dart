import 'package:bestBrain/model/provider/jail_model.dart';
import 'package:bestBrain/pages/jail_page/child/bottom_container.dart';
import 'package:bestBrain/pages/jail_page/child/jail_people.dart';
import 'package:bestBrain/r.dart';
import 'package:flutter/material.dart';
import 'package:native_color/native_color.dart';
import 'package:provider/provider.dart';

import 'child/top_cartoon.dart';
import 'child/top_cartoon_message_box.dart';
import 'child/top_home.dart';

class JailPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var model = Provider.of<JailModel>(context, listen: false)..setContext(context);

    return WillPopScope(
      child: Scaffold(
        backgroundColor: HexColor('#CECECE'),
        resizeToAvoidBottomPadding: false,
        body: Container(
          decoration: BoxDecoration(
            image: DecorationImage(image: AssetImage(R.assetsImagesImgJailBg), fit: BoxFit.cover, alignment: Alignment.bottomCenter),
          ),
          child: SafeArea(
            bottom: false,
            child: Stack(
              children: <Widget>[
                Padding(
                  padding: EdgeInsets.only(top: 86),
                  child: JailPeople(),
                ),
                Positioned(
                  left: -38,
                  top: 5,
                  child: TopCartoon(),
                ),
                Positioned(
                  right: 16,
                  top: 5,
                  child: TopHome(),
                ),
                Positioned(
                  left: 45,
                  right: MediaQuery.of(context).size.width / 4,
                  top: 65,
                  child: TopCartoonMessageBox(),
                ),
                Align(
                  alignment: Alignment.bottomCenter,
                  child: BottomContainer(),
                ),
              ],
            ),
          ),
        ),
      ),
      onWillPop: () async {
        model.logic.onHome();
        return false;
      },
    );
  }
}
