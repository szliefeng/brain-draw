import 'package:bestBrain/model/provider/home_scene_model.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/widgets/stroke_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/size_extension.dart';
import 'package:provider/provider.dart';

class SceneLock extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 53.w,
      height: 52.w,
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(R.assetsImagesIcSceneLockScene)),
      ),
      child: Stack(
        children: <Widget>[
          Align(
            alignment: Alignment(0, -0.3),
            child: _Level(),
          ),
        ],
      ),
    );
  }
}

class _Level extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<HomeSceneModel, int>(
      builder: (_, level, child) => StrokeTextWidget(
        text: '$level',
        fontSize: 16.sp,
        strokeWidth: 3.w,
      ),
      selector: (_, model) => model.upgradeScene?.level,
    );
  }
}
