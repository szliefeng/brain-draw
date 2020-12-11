import 'package:bestBrain/model/provider/admob_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tuple/tuple.dart';

class TmpAdMobBanner extends StatelessWidget {
  final color;
  final bool alwaysShow;

  TmpAdMobBanner({this.color = Colors.transparent, this.alwaysShow = false});

  @override
  Widget build(BuildContext context) {
    return Selector<AdMobModel, Tuple2>(
      builder: (context, tuple, child) => Offstage(
        offstage: !tuple.item1,
        child: Container(
          height: tuple.item2,
          color: color,
        ),
      ),
      selector: (_, model) => Tuple2(model.isBanner || alwaysShow, model.bannerHeight.toDouble()),
    );
  }
}
