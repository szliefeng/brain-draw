import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/model/provider/home_model.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/widgets/click_scale_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeTop extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: <Widget>[
          Container(
            height: 44,
            margin: EdgeInsets.only(left: 11.5, right: 10, top: 6.5),
            child: Stack(
              children: <Widget>[
                Align(
                  alignment: Alignment.centerLeft,
                  child: _Settings(),
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      _Light(),
                      SizedBox(width: 10.5),
                      _Coin(),
                    ],
                  ),
                )
              ],
            ),
          ),
          SizedBox(height: 7),
          Row(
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

class _Light extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 96,
      height: 38,
      padding: EdgeInsets.only(left: 30, right: 20),
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(R.assetsImagesIcLightBg)),
      ),
      alignment: Alignment.center,
      child: Selector<GlobalModel, int>(
        builder: (_, count, child) => Text(
          '$count',
          style: TextStyle(fontSize: 16, fontFamily: 'baloob'),
        ),
        selector: (_, model) => model.tipCount,
      ),
    );
  }
}

class _Coin extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 92,
      height: 32,
      padding: EdgeInsets.only(left: 32, right: 20),
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(R.assetsImagesIcCoinBg)),
      ),
      alignment: Alignment.center,
      child: Text(
        '999',
        style: TextStyle(fontSize: 16, fontFamily: 'baloob'),
      ),
    );
  }
}
