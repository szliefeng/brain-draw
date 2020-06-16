import 'package:bestBrain/model/provider/admob_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_device_type/flutter_device_type.dart';
import 'package:provider/provider.dart';

class TmpAdMobBanner extends StatefulWidget {
  final color;
  final double heightOffset;

  TmpAdMobBanner({this.color = Colors.black, this.heightOffset = 0});

  @override
  _TmpAdMobBannerState createState() => new _TmpAdMobBannerState();
}

class _TmpAdMobBannerState extends State<TmpAdMobBanner> {
  @override
  Widget build(BuildContext context) {
    //banner的高
    double _bannerHeight = Device.get().isTablet ? 100 : 50;

    var height = _bannerHeight - widget.heightOffset;

    return height > 0
        ? Consumer<AdMobModel>(
            builder: (context, model, child) => Offstage(
              offstage: !model.isBanner,
              child: Container(
                height: height,
                color: widget.color,
              ),
            ),
          )
        : Container();
  }
}
