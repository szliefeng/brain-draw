import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/provider/home_detective_model.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:bestBrain/widgets/stroke_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeDetectiveGo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<HomeDetectiveModel, bool>(
      builder: (_, showGo, child) => AnimatedSwitcher(
        duration: const Duration(milliseconds: 250),
        child: Visibility(
          key: ValueKey(showGo),
          visible: showGo,
          child: _HomeDetectiveGo(),
        ),
      ),
      selector: (_, model) => model.showGo,
    );
  }
}

class _HomeDetectiveGo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Provider.of<HomeDetectiveModel>(context, listen: false).logic.startDetective(),
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      child: Container(
        width: 220.w,
        height: 85.w,
        alignment: Alignment.center,
        decoration: BoxDecoration(image: DecorationImage(image: AssetImage(R.assetsImagesHomeBallListGoBg))),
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
