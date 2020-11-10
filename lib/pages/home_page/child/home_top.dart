import 'package:bestBrain/model/provider/home_model.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/widgets/click_scale_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/size_extension.dart';

class HomeTop extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44.w,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          SizedBox(width: 10.5.w),
          _Settings(),
          Expanded(child: Container()),
          _Pen(),
          SizedBox(width: 11.5.w),
          _SignIn(),
          SizedBox(width: 11.5.w),
          _Store(),
          SizedBox(width: 13.5.w),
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
      width: 38.w,
      height: 37.w,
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
      width: 38.w,
      height: 37.w,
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
      width: 38.w,
      height: 37.w,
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
      width: 44.w,
      height: 44.w,
      child: Image.asset(R.assetsImagesHomeSetting),
    );
  }
}
