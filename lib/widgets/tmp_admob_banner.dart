import 'package:bestBrain/model/provider/admob_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class TmpAdMobBanner extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Consumer<AdMobModel>(
      builder: (context, model, child) => Offstage(
        offstage: !model.isBanner,
        child: Container(
          height: model.bannerHeight.toDouble(),
          color: Colors.black,
        ),
      ),
    );
  }
}
