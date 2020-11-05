import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/model/provider/home_model.dart';
import 'package:bestBrain/model/provider/player_model.dart';
import 'package:bestBrain/pages/home_page/child/home_pet_page/child/home_pet_change_anim.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/widgets/click_scale_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomePetTop extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100 + MediaQuery.of(context).padding.top,
      child: Stack(
        children: <Widget>[
          Align(
            alignment: Alignment.topLeft,
            child: HomePetSlideAnim(
              tween: Tween<Offset>(begin: Offset.zero, end: Offset(-1, 0)),
              child: Container(
                margin: EdgeInsets.only(top: MediaQuery.of(context).padding.top + 6, left: 10.5),
                child: _Settings(),
              ),
            ),
          ),
          Positioned(
            top: 0,
            right: 9.5,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                HomePetSlideAnim(
                  tween: Tween<Offset>(begin: Offset.zero, end: Offset(0, -1)),
                  child: Container(
                    margin: EdgeInsets.only(top: MediaQuery.of(context).padding.top + 9.5),
                    child: Light(),
                  ),
                ),
                SizedBox(width: 7.5),
                Container(
                  margin: EdgeInsets.only(top: MediaQuery.of(context).padding.top + 9.5),
                  child: Coin(),
                ),
              ],
            ),
          ),
          Positioned(
            right: 0,
            top: 57 + MediaQuery.of(context).padding.top,
            child: HomePetSlideAnim(
              tween: Tween<Offset>(begin: Offset.zero, end: Offset(1, 0)),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  _Pen(),
                  SizedBox(width: 11.5),
                  _SignIn(),
                  SizedBox(width: 11.5),
                  _Store(),
                  SizedBox(width: 13.5),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Settings extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ClickScaleWidget(
      onTap: () => Provider.of<HomeModel>(context, listen: false).logic.onSettings(),
      scale: 0.9,
      width: 44,
      height: 44,
      child: Image.asset(R.assetsImagesHomeSetting),
    );
  }
}

class _Pen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ClickScaleWidget(
      onTap: () => Provider.of<HomeModel>(context, listen: false).logic.onPen(),
      scale: 0.9,
      width: 38,
      height: 37,
      child: Image.asset(R.assetsImagesHomeTopBarPen),
    );
  }
}

class _SignIn extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ClickScaleWidget(
      onTap: () => Provider.of<HomeModel>(context, listen: false).logic.onSignIn(),
      scale: 0.9,
      width: 38,
      height: 37,
      child: Image.asset(R.assetsImagesHomeTopBarSignin),
    );
  }
}

class _Store extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ClickScaleWidget(
      onTap: () => Provider.of<HomeModel>(context, listen: false).logic.onStore(),
      scale: 0.9,
      width: 38,
      height: 37,
      child: Image.asset(R.assetsImagesHomeTopBarStore),
    );
  }
}

class Light extends StatelessWidget {
  final bool enable;

  Light({this.enable = true});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: !enable ? null : () => Provider.of<GlobalModel>(context, listen: false).logic.onLight(context),
      child: Container(
        width: 94,
        height: 40,
        padding: EdgeInsets.only(left: 28, right: 22, top: 1),
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage(R.assetsImagesIcLightBg)),
        ),
        alignment: Alignment(0, 0.1),
        child: Selector<PlayerModel, int>(
          builder: (_, light, child) => Text(
            '$light',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16, fontFamily: 'baloob'),
            maxLines: 1,
          ),
          selector: (_, model) => model.light,
        ),
      ),
    );
  }
}

class LightNormal extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 87.5,
      height: 39,
      padding: EdgeInsets.only(left: 28, right: 7, top: 1),
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(R.assetsImagesIcLightNormalBg)),
      ),
      alignment: Alignment(0, 0.1),
      child: Selector<PlayerModel, int>(
        builder: (_, light, child) => Text(
          '$light',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 16, fontFamily: 'baloob'),
          maxLines: 1,
        ),
        selector: (_, model) => model.light,
      ),
    );
  }
}

class Coin extends StatelessWidget {
  final bool enable;

  Coin({this.enable = true});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: !enable ? null : () => Provider.of<GlobalModel>(context, listen: false).logic.onCoin(context),
      child: Container(
        width: 94,
        height: 40,
        padding: EdgeInsets.only(left: 30, right: 20, top: 1),
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage(R.assetsImagesIcCoinBg)),
        ),
        alignment: Alignment(0, 0.1),
        child: Selector<PlayerModel, int>(
          builder: (_, coin, child) => Text(
            '$coin',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16, fontFamily: 'baloob'),
            maxLines: 1,
          ),
          selector: (_, model) => model.coin,
        ),
      ),
    );
  }
}

class CoinNormal extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 87.5,
      height: 39,
      padding: EdgeInsets.only(left: 30, right: 5, top: 1),
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(R.assetsImagesIcCoinNormalBg)),
      ),
      alignment: Alignment(0, 0.1),
      child: Selector<PlayerModel, int>(
        builder: (_, coin, child) => Text(
          '$coin',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 16, fontFamily: 'baloob'),
          maxLines: 1,
        ),
        selector: (_, model) => model.coin,
      ),
    );
  }
}
