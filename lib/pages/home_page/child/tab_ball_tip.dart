import 'dart:async';

import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/provider/home_model.dart';
import 'package:bestBrain/model/provider/lock_mode_model.dart';
import 'package:bestBrain/r.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/size_extension.dart';
import 'package:native_color/native_color.dart';
import 'package:provider/provider.dart';

class TabBallTip extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<HomeModel, bool>(
      builder: (_, isShow, child) => isShow ? _TabBallTip() : SizedBox.shrink(),
      selector: (_, model) => model.showTabBalTip,
    );
  }
}

class _TabBallTip extends StatefulWidget {
  @override
  __TabBallTipState createState() => __TabBallTipState();
}

class __TabBallTipState extends State<_TabBallTip> with SingleTickerProviderStateMixin {
  AnimationController _controller;
  CurvedAnimation _animation;
  HomeModel _model;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 250));

    _animation = CurvedAnimation(parent: _controller, curve: const ElasticOutCurve(1.2), reverseCurve: Curves.easeInCubic);

    _controller.forward();

    _model = Provider.of<HomeModel>(context, listen: false)..setTabBallTipController(_controller);

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.dismissed) {
        _model.logic.hideTabBallTip();
      }
    });
  }

  @override
  void dispose() {
    _model.setTabBallTipController(null);
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (_, child) => Transform.scale(
        scale: _animation.value,
        alignment: Alignment(0.5, 1.5),
        child: child,
      ),
      child: Container(
        width: 180.w,
        height: 66.w,
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage(R.assetsImagesIcTabBallTip)),
        ),
        alignment: Alignment(0, -0.3),
        padding: EdgeInsets.symmetric(horizontal: 10.w),
        child: Selector<LockModeModel, int>(
          builder: (_, level, child) => RichText(
            text: TextSpan(
              children: [
                TextSpan(text: S.of(context).the_mode_is_opened_after(S.of(context).ball)),
                TextSpan(text: ' '),
                TextSpan(text: '$level ${S.of(context).levels}', style: TextStyle(color: HexColor('#F0504D'))),
              ],
              style: TextStyle(color: Colors.black, fontSize: 14, fontWeight: FontWeight.bold, height: 1.5),
            ),
            textAlign: TextAlign.center,
          ),
          selector: (_, model) => model.lockModeMap[LOCK_BALL].level,
        ),
      ),
    );
  }
}
