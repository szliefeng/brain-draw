import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/provider/home_model.dart';
import 'package:bestBrain/model/provider/lock_mode_model.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/widgets/tip_anim.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:bestBrain/utils/hex_color.dart';
import 'package:provider/provider.dart';

class TabDetectiveTip extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<HomeModel, bool>(
      builder: (_, isShow, child) => isShow ? _TabDetectiveTip() : SizedBox.shrink(),
      selector: (_, model) => model.showTabDetectiveTip,
    );
  }
}

class _TabDetectiveTip extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var model = Provider.of<HomeModel>(context, listen: false);

    return TipAnim(
      child: Container(
        width: 180.w,
        height: 68.w,
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage(R.assetsImagesIcTabDetectiveTip)),
        ),
        alignment: Alignment(0, -0.3),
        padding: EdgeInsets.symmetric(horizontal: 10.w),
        child: Selector<LockModeModel, int>(
          builder: (_, level, child) => RichText(
            text: TextSpan(
              children: [
                TextSpan(text: S.of(context).afterLevels(level), style: TextStyle(color: HexColor('#F0504D'))),
                TextSpan(text: ','),
                TextSpan(text: S.of(context).startMode(S.of(context).detective)),
              ],
              style: TextStyle(color: Colors.black, fontSize: 14.sp, fontWeight: FontWeight.bold, height: 1.5),
            ),
            textAlign: TextAlign.center,
          ),
          selector: (_, model) => model.lockModeMap[LOCK_DETECTIVE]!.level,
        ),
      ),
      alignment: Alignment(0.5, 1.5),
      onUpdateController: (controller) => model.setTabDetectiveTipController(controller),
      onDismiss: () => model.logic.hideTabDetectiveTip(),
    );
  }
}
