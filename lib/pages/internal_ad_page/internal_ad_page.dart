import 'package:bestBrain/model/provider/internal_ad_model.dart';
import 'package:bestBrain/pages/internal_ad_page/child/internal_ad_bg.dart';
import 'package:bestBrain/pages/internal_ad_page/child/internal_ad_close.dart';
import 'package:bestBrain/pages/internal_ad_page/child/internal_ad_tag.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'child/internal_ad_center.dart';
import 'child/internal_ad_countdown.dart';

class InternalAdPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var model = Provider.of<InternalAdModel>(context, listen: false)..setContext(context);

    return WillPopScope(
        child: Scaffold(
          resizeToAvoidBottomPadding: false,
          body: InternalAdBg(
            child: SafeArea(
              top: false,
              child: Stack(
                alignment: Alignment.center,
                fit: StackFit.expand,
                children: <Widget>[
                  Align(
                    alignment: Alignment.topLeft,
                    child: InternalAdTag(),
                  ),
                  Positioned(
                    top: 14.5,
                    right: 15.5,
                    child: InternalAdCountdown(),
                  ),
                  Align(
                    alignment: Alignment.topRight,
                    child: InternalAdClose(),
                  ),
                  Center(
                    child: InternalAdCenter(),
                  ),
                ],
              ),
            ),
          ),
        ),
        onWillPop: () async => model.showClose);
  }
}
