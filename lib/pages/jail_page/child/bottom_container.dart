import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/provider/jail_model.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/widgets/rebound_translate_anim.dart';
import 'package:bestBrain/widgets/stroke_text_widget.dart';
import 'package:bestBrain/widgets/tmp_admob_banner.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BottomContainer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: <Widget>[
          Expanded(
            child: Align(
              alignment: Alignment(0, 0.8),
              child: _NextCase(),
            ),
          ),
          TmpAdMobBanner(),
        ],
      ),
    );
  }
}

class _NextCase extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ReboundTranslationAnim(
      child: InkWell(
        onTap: () => Provider.of<JailModel>(context, listen: false).logic.onNextCase(),
        child: Container(
          width: 220.w,
          height: 65.w,
          decoration: BoxDecoration(
            image: DecorationImage(image: AssetImage(R.assetsImagesHomeBallListGoBg)),
          ),
          alignment: Alignment.center,
          child: StrokeTextWidget(
            text: S.of(context).next_case,
            fontSize: 20.sp,
          ),
        ),
      ),
    );
  }
}
