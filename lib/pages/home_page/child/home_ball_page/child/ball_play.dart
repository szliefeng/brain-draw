import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/provider/home_ball_model.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:bestBrain/widgets/stroke_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class BallPlay extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Provider.of<HomeBallModel>(context, listen: false).logic.onPlay(),
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      child: Container(
        width: 220,
        height: 85,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage(R.assetsImagesHomeBallListGoBg)),
        ),
        child: StrokeTextWidget(
          text: S.of(context).go,
          fontSize: 28,
          fontWeight: getFontWeight(context),
          fontFamily: getFamilyName(context),
        ),
      ),
    );
  }
}
