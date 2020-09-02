import 'dart:math';

import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/provider/home_model.dart';
import 'package:bestBrain/r.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeBottomBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(maxHeight: min(92, MediaQuery.of(context).size.height / 6)),
      child: Stack(
        children: <Widget>[
          Positioned.fill(
            child: Container(
              alignment: Alignment.bottomCenter,
              child: FractionallySizedBox(
                widthFactor: 1,
                heightFactor: 0.8,
                child: Image.asset(R.assetsImagesHomeBottomBarBg,fit: BoxFit.fill),
              ),
            ),
          ),
          Align(
            alignment: Alignment.topCenter,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: <Widget>[
                  InkWell(
                    onTap: ()async{
                      var model = Provider.of<HomeModel>(context, listen: false);
                      await model.startPlay(context);
                    },
                    highlightColor: Colors.transparent,
                    splashColor: Colors.transparent,
                    child: Container(
                      width: 88,
                      height: 88,
                      decoration: BoxDecoration(image: DecorationImage(image: AssetImage(R.assetsImagesHomeBottomBarMainLine))),
                      alignment: Alignment(0.0,0.68),
                      child: Text(
                        S.of(context).mainLine,
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.black
                        ),
                      ),
                    ),
                  ),
                InkWell(
                  onTap: (){
                    Provider.of<HomeModel>(context, listen: false).startBallsPlay(context);
                  },
                  highlightColor: Colors.transparent,
                  splashColor: Colors.transparent,
                  child: Container(
                    width: 88,
                    height: 88,
                    decoration: BoxDecoration(image: DecorationImage(image: AssetImage(R.assetsImagesHomeBottomBarDeveloping))),
                    alignment: Alignment(0.0,0.68),
                    child: Text(
                      S.of(context).developing,
                      style: TextStyle(
                          fontSize: 11,
                          color: Colors.black
                      ),
                    ),
                  ),
                ),
                InkWell(
                  onTap: (){
                  },
                  highlightColor: Colors.transparent,
                  splashColor: Colors.transparent,
                  child: Container(
                    width: 88,
                    height: 88,
                    decoration: BoxDecoration(image: DecorationImage(image: AssetImage(R.assetsImagesHomeBottomBarDeveloping))),
                    alignment: Alignment(0.0,0.68),
                    child: Text(
                      S.of(context).developing,
                      style: TextStyle(
                          fontSize: 11,
                          color: Colors.black
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
