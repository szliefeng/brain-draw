import 'package:bestBrain/model/provider/home_main_line_list_model.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/widgets/click_scale_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class MainLineListTop extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<HomeMainLineListModel,bool>(
      selector: (context,model) => model.isShrinkageTopBar,
      builder: (context,isShrinkage,child) => AnimatedContainer(
        duration: Duration(milliseconds: 250),
        alignment: Alignment.center,
        height: isShrinkage ? 0 : 43,
        child: child,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          SizedBox(width: 10.5),
          _Back(),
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
      onTap: () => Provider.of<HomeMainLineListModel>(context, listen: false).logic.onPen(),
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
      onTap: () => Provider.of<HomeMainLineListModel>(context, listen: false).logic.onSignIn(),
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
      onTap: () => Provider.of<HomeMainLineListModel>(context, listen: false).logic.onStore(),
      scale: 0.9,
      width: 38,
      height: 37,
      child: Image.asset(R.assetsImagesHomeTopBarStore),
    );
  }
}

class _Back extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () => Provider.of<HomeMainLineListModel>(context, listen: false).logic.onBack(),
      child: Image.asset(
        R.assetsImagesIcBack,
        width: 43,
      ),
    );
  }
}
