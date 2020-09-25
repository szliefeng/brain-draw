import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/r.dart';
import 'package:flutter/material.dart';

class PassAllTopCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 306,
      height: 348,
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(R.assetsImagesPassAllDialogBg)),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: <Widget>[
          Positioned(
            top: 36.5,
            child: _TopContainer(),
          ),
          Positioned(
            bottom: 78,
            child: Text(
              S.of(context).passAll,
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
          ),
          Positioned(
            top: 272,
            child: Text(
              S.of(context).game_complete_stay_tuned,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ),
          Align(
            alignment: Alignment.topRight,
            child: _Close(),
          ),
        ],
      ),
    );
  }
}

class _TopContainer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 277,
      height: 201,
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(R.assetsImagesGameCompleteUnderDevelopment)),
      ),
      alignment: Alignment.topCenter,
      child: Container(
        width: 149,
        height: 51,
        margin: EdgeInsets.only(top: 3),
        alignment: Alignment(0.0, -0.3),
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage(R.assetsImagesGameCompleteUnderDevelopmentBg)),
        ),
        child: Text(
          S.of(context).underDevelopment,
          style: TextStyle(
            color: Colors.black,
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

class _Close extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: ()=> Navigator.pop(context),
      child: Padding(
        padding: EdgeInsets.all(18),
        child: Image.asset(
          R.assetsImagesIcClose,
          width: 18,
        ),
      ),
    );
  }
}
