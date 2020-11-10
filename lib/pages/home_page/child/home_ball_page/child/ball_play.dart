import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/provider/home_ball_model.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:bestBrain/widgets/stroke_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/size_extension.dart';

class BallPlay extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Provider.of<HomeBallModel>(context, listen: false).logic.onPlay(),
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      child: Container(
        width: 220.w,
        height: 85.w,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage(R.assetsImagesHomeBallListGoBg)),
        ),
        child: StrokeTextWidget(
          text: S.of(context).go,
          fontSize: 28.sp,
          fontWeight: getFontWeight(context),
          fontFamily: getFamilyName(context),
        ),
      ),
    );
  }
}
