import 'package:bestBrain/model/provider/home_model.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/widgets/click_scale_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeTop extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          SizedBox(width: 10.5),
          _Settings(),
          Expanded(child: Container()),
          _Pen(),
          SizedBox(width: 11.5),
          _SignIn(),
          SizedBox(width: 11.5),
          _Store(),
          SizedBox(width: 13.5),
        ],
      ),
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
