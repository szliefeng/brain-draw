import 'package:bestBrain/model/provider/admob_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tuple/tuple.dart';

class TmpAdMobBanner extends StatefulWidget {
  final color;

  TmpAdMobBanner({this.color = Colors.black});

  @override
  _TmpAdMobBannerState createState() => new _TmpAdMobBannerState();
}

class _TmpAdMobBannerState extends State<TmpAdMobBanner> {
  @override
  Widget build(BuildContext context) {
    return Selector<AdMobModel, Tuple2>(
      builder: (context, tuple, child) => Offstage(
        offstage: !tuple.item1,
        child: Container(
          height: tuple.item2,
          color: widget.color,
        ),
      ),
      selector: (_, model) => Tuple2(model.isBanner, model.bannerHeight.toDouble()),
    );
  }
}
