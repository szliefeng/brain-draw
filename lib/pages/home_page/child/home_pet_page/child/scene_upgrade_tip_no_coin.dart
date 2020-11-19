import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/provider/home_pet_model.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/widgets/tip_anim.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/size_extension.dart';

class SceneUpgradeTipNoCoin extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<HomePetModel, bool>(
      builder: (_, isShow, child) => isShow ? _SceneUpgradeTipNoCoin() : SizedBox.shrink(),
      selector: (_, model) => model.showUpgradeNoCoinTip,
    );
  }
}

class _SceneUpgradeTipNoCoin extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var model = Provider.of<HomePetModel>(context, listen: false);

    return TipAnim(
      child: Container(
        width: 172.5.w,
        height: 57.w,
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage(R.assetsImagesIcUpgradeNoCoinTipBg)),
        ),
        alignment: Alignment(0, -0.3),
        padding: EdgeInsets.symmetric(horizontal: 12.w),
        child: Text(
          S.of(context).not_enough_gold,
          style: TextStyle(fontSize: 13.sp, fontWeight: FontWeight.bold),
          textAlign: TextAlign.center,
        ),
      ),
      alignment: Alignment(-0.9, 1),
      onUpdateController: (controller) => model.setUpgradeNoCoinTipController(controller),
      onDismiss: () => model.logic.hideUpgradeNoCoinTip(),
    );
  }
}
