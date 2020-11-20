import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/provider/home_pet_model.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/widgets/tip_anim.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/size_extension.dart';

class SceneUpgradeTip extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<HomePetModel, bool>(
      builder: (_, isShow, child) => isShow ? _SceneUpgradeTip() : SizedBox.shrink(),
      selector: (_, model) => model.showUpgradeTip,
    );
  }
}

class _SceneUpgradeTip extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var model = Provider.of<HomePetModel>(context, listen: false);
    var widget;
    var offset;
    if (model.petSceneUpgradeTip == PetSceneUpgradeTip.noCoin) {
      widget = _NoTip();
      offset = Offset(35.w, -37.w);
    } else if (model.petSceneUpgradeTip == PetSceneUpgradeTip.fullLevel) {
      widget = _FullLevel();
      offset = Offset(38.w, -27.w);
    }

    return Transform.translate(
      offset: offset,
      child: TipAnim(
        child: widget,
        alignment: Alignment(-0.9, 1),
        onUpdateController: (controller) => model.setUpgradeTipController(controller),
        onDismiss: () => model.logic.hideUpgradeTip(),
      ),
    );
  }
}

class _NoTip extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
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
    );
  }
}

class _FullLevel extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 112.w,
      height: 45.w,
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(R.assetsImagesIcUpgradeFullLevelTipBg)),
      ),
      alignment: Alignment(0, -0.1),
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      child: Text(
        S.of(context).fullLevel,
        style: TextStyle(fontSize: 13.sp, fontWeight: FontWeight.bold),
        textAlign: TextAlign.center,
      ),
    );
  }
}
