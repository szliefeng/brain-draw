import 'package:bestBrain/model/provider/home_pet_model.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/widgets/stroke_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/size_extension.dart';
import 'package:provider/provider.dart';

class SceneMax extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      highlightColor: Colors.transparent,
      splashColor: Colors.transparent,
      onTap: () => Provider.of<HomePetModel>(context, listen: false).logic.onSceneMax(),
      child: Container(
        width: 53.w,
        height: 52.w,
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage(R.assetsImagesIcFullLevelScene)),
        ),
        alignment: Alignment(0.0,-0.2),
        child: StrokeTextWidget(
          text: '20',
          fontSize: 16.sp,
          strokeWidth: 3.w,
        ),
      ),
    );
  }
}
