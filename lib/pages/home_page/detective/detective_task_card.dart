import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/bean/game_detective_bean.dart';
import 'package:bestBrain/model/provider/home_detective_model.dart';
import 'package:bestBrain/r.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:native_color/native_color.dart';
import 'package:provider/provider.dart';

import 'detective_card_photo.dart';

class DetectiveTaskCard extends StatelessWidget {
  final int customsPass;
  final GameDetectiveBean gameDetectiveBean;

  DetectiveTaskCard({@required this.customsPass, @required this.gameDetectiveBean, Key key}): super(key: key);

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
            // Photo
            Selector<HomeDetectiveModel, String>(
              builder: (_, image, child) => DetectiveCardPhoto(
                image: image,
              ),
              selector: (_, model) {
                if (model.passCustomsPass != customsPass || gameDetectiveBean == null) return null;

                return gameDetectiveBean.peopleSvgPathList[gameDetectiveBean.answerIndex];
              },
            ),
            // Title
            Positioned(
              bottom: 69,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  _Task(),
                  _Desc(taskTitle: gameDetectiveBean?.title?.value ?? ''),
                ],
              ),
            ),
            // APPROVED
            Positioned(
              right: 36,
              bottom: 19.5,
              child: Selector<HomeDetectiveModel, bool>(
                builder: (_, visible, child) => Visibility(
                  visible: visible,
                  child: _Approved(),
                ),
                selector: (_, model) => model.passCustomsPass == customsPass,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Desc extends StatelessWidget {
  final String taskTitle;

  _Desc({this.taskTitle});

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
      child: Text(
        taskTitle,
        style: TextStyle(color: HexColor('#DBA779'), fontSize: 16, fontWeight: FontWeight.bold),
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
