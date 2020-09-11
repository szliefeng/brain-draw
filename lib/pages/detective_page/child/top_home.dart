import 'package:bestBrain/model/provider/detective_model.dart';
import 'package:bestBrain/r.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class TopHome extends StatelessWidget {
  final String isBackHome;

  TopHome({this.isBackHome});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () => Provider.of<DetectiveModel>(context, listen: false).logic.onHome(),
      child: Padding(
        padding: EdgeInsets.only(left: 16),
        child: Image.asset(
          R.assetsImagesGameTopBarSetting,
          width: 35,
        ),
      ),
    );
  }
}
