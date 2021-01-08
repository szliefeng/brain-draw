import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/r.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/size_extension.dart';
import 'package:supercharged/supercharged.dart';

class EraseBottomTip extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<GameModel, bool>(
      builder: (_, isShowTip, child) => IgnorePointer(
        ignoring: isShowTip,
        child: AnimatedOpacity(opacity: isShowTip ? 0.0 : 1.0, duration: 250.milliseconds, child: child),
      ),
      child: Container(
        height: 74.w,
        alignment: Alignment.center,
        child: InkWell(
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
          onTap: () {
            Provider.of<GameModel>(context, listen: false).usingTips();
          },
          child: Container(
            width: 136.w,
            height: 74.w,
            alignment: Alignment.center,
            decoration: BoxDecoration(image: DecorationImage(image: AssetImage(R.assetsImagesEraseTipBg))),
            child: Image.asset(R.assetsImagesStoreLightBulb, width: 45.w, height: 46.w),
          ),
        ),
      ),
      selector: (_, model) => model.eraseDrawImpl()?.isShowTip ?? false,
    );
  }
}