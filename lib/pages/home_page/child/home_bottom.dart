import 'dart:math';

import 'package:bestBrain/model/provider/home_model.dart';
import 'package:bestBrain/pages/home_page/child/home_pet_page/child/home_pet_change_anim.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/widgets/tmp_admob_banner.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeBottom extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return HomePetSlideAnim(
      tween: Tween<Offset>(begin: Offset.zero, end: Offset(0, 1)),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Container(
              height: 163,
              margin: EdgeInsets.only(bottom: max(MediaQuery.of(context).size.height * 0.05, 26)),
              child: Stack(
                children: <Widget>[
                  Align(
                    alignment: Alignment.center,
                    child: _PlayList(),
                  ),
                  Align(
                    alignment: Alignment(-0.8, 0.9),
                    child: _Ball(),
                  ),
                  Align(
                    alignment: Alignment(0.8, 0.9),
                    child: _Detective(),
                  ),
                ],
              ),
            ),
            TmpAdMobBanner(),
          ],
        ),
      ),
    );
  }
}

class _PlayList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 184,
      height: 163,
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(R.assetsImagesHomePlayList)),
      ),
      child: Stack(
        children: <Widget>[
          Align(
            alignment: Alignment.bottomCenter,
            child: InkWell(
              splashColor: Colors.transparent,
              highlightColor: Colors.transparent,
              onTap: () => Provider.of<HomeModel>(context, listen: false).logic.onPlay(),
              child: SizedBox(
                width: 130,
                height: 140,
              ),
            ),
          ),
          Positioned(
            right: 0,
            top: 0,
            child: InkWell(
              splashColor: Colors.transparent,
              highlightColor: Colors.transparent,
              onTap: () => Provider.of<HomeModel>(context, listen: false).logic.onList(initPage: 1),
              child: SizedBox(
                width: 60,
                height: 60,
              ),
            ),
          ),
          Positioned(
            child: InkWell(
              splashColor: Colors.transparent,
              highlightColor: Colors.transparent,
              onTap: () => Provider.of<HomeModel>(context, listen: false).logic.onList(),
              child: SizedBox(
                width: 60,
                height: 60,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Ball extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () => Provider.of<HomeModel>(context, listen: false).logic.onBall(),
      child: Image.asset(
        R.assetsImagesHomeBall,
        width: 75,
      ),
    );
  }
}

class _Detective extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () => Provider.of<HomeModel>(context, listen: false).logic.onDetective(),
      child: Image.asset(
        R.assetsImagesHomeDetective,
        width: 75,
      ),
    );
  }
}
