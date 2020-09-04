import 'dart:math';

import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/provider/home_model.dart';
import 'package:bestBrain/r.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeBottomBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<HomeModel,int>(
      selector: (context,model) => model.currentTab,
      builder: (context,index,child) => Container(
        constraints: BoxConstraints(maxHeight: min(95, MediaQuery.of(context).size.height / 6)),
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
                crossAxisAlignment: CrossAxisAlignment.end,
                children: <Widget>[
                    InkWell(
                      onTap: ()async{
                        var model = Provider.of<HomeModel>(context, listen: false);
                        await model.startPlay(context);
                      },
                      highlightColor: Colors.transparent,
                      splashColor: Colors.transparent,
                      child: Container(
                        width: index == 0 ? 88 : 72,
                        height: index == 0 ? 84 : 69,
                        decoration: BoxDecoration(image: DecorationImage(image: AssetImage(R.assetsImagesHomeBottomBarMainLineOn))),
                        alignment: Alignment(0.0,0.74),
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

                    },
                    highlightColor: Colors.transparent,
                    splashColor: Colors.transparent,
                    child: Container(
                      width: 72,
                      height: 69,
                      decoration: BoxDecoration(image: DecorationImage(image: AssetImage(R.assetsImagesHomeBottomBarDeveloping))),
                      alignment: Alignment(0.0,0.75),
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
                      width: 72,
                      height: 69,
                      decoration: BoxDecoration(image: DecorationImage(image: AssetImage(R.assetsImagesHomeBottomBarDeveloping))),
                      alignment: Alignment(0.0,0.75),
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
      ),
    );
  }
}
