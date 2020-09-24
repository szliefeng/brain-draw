import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/provider/home_detective_model.dart';
import 'package:bestBrain/r.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:native_color/native_color.dart';
import 'package:provider/provider.dart';

import 'detective_card_photo.dart';

class DetectiveTaskCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 265,
      height: 348,
      margin: EdgeInsets.symmetric(horizontal: 51),
      child: Container(
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage(R.assetsImagesTaskCard)),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: <Widget>[
            DetectiveCardPhoto(image: 'assets/people/1_1.svg'),
            Positioned(
              bottom: 69,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  _Task(),
                  _Desc(),
                ],
              ),
            ),
            Positioned(
              right: 36,
              bottom: 19.5,
              child: _Approved(),
            ),
          ],
        ),
      ),
    );
  }
}

class _Desc extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 183,
      height: 83,
      decoration: BoxDecoration(
        color: HexColor('#886040'),
        border: Border.all(color: HexColor('#6A4B30'), width: 3),
        borderRadius: BorderRadius.circular(15),
      ),
      alignment: Alignment.center,
      child: Selector<HomeDetectiveModel, String>(
        builder: (_, title, child) => Text(
          title,
          style: TextStyle(color: HexColor('#DBA779'), fontSize: 16, fontWeight: FontWeight.bold),
        ),
        selector: (_, model) => model.gameDetectiveBean?.title?.value ?? '',
      ),
    );
  }
}

class _Task extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      alignment: Alignment.center,
      child: Text(
        S.of(context).task,
        style: TextStyle(color: HexColor('#533924'), fontSize: 26, fontWeight: FontWeight.bold),
      ),
    );
  }
}

class _Approved extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Image.asset(
      R.assetsImagesIcApproved,
      width: 77,
    );
  }
}
