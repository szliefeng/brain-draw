import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/provider/home_model.dart';
import 'package:bestBrain/model/provider/lock_mode_model.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/widgets/tip_anim.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/size_extension.dart';
import 'package:native_color/native_color.dart';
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
          image: DecorationImage(image: AssetImage(R.assetsImagesIcTabBallTip)),
        ),
        alignment: Alignment(0, -0.3),
        padding: EdgeInsets.symmetric(horizontal: 10.w),
        child: Selector<LockModeModel, int>(
          builder: (_, level, child) => RichText(
            text: TextSpan(
              children: [
                TextSpan(text: S.of(context).afterLevels(level), style: TextStyle(color: HexColor('#F0504D'))),
                TextSpan(text: ','),
                TextSpan(text: S.of(context).startMode(S.of(context).story)),
              ],
              style: TextStyle(color: Colors.black, fontSize: 14.sp, fontWeight: FontWeight.bold, height: 1.5),
            ),
            textAlign: TextAlign.center,
          ),
          selector: (_, model) => model.lockModeMap[gameStoryList[0].title].level,
        ),
      ),
      alignment: Alignment(0, 1.5),
      onUpdateController: (controller) => model.setTabDetectiveTipController(controller),
      onDismiss: () => model.logic.hideTabDetectiveTip(),
    );
  }
}
