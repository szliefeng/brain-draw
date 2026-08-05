import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/provider/people_choose_model.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/widgets/stroke_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PeopleArrest extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<PeopleChooseModel, bool>(
      builder: (_, visible, child) => AnimatedSwitcher(
        duration: const Duration(milliseconds: 250),
        child: Visibility(
          key: ValueKey(visible),
          visible: visible,
          child: _Arrest(),
        ),
      ),
      selector: (_, model) => model.showArrest,
    );
  }
}

class _Arrest extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Provider.of<PeopleChooseModel>(context, listen: false).logic.arrest(),
      child: Container(
        width: 175.w,
        height: 68.w,
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage(R.assetsImagesIcArrest)),
        ),
        alignment: Alignment.center,
        child: StrokeTextWidget(
          text: S.of(context).arrest,
          fontSize: 26.sp,
        ),
      ),
    );
  }
}
