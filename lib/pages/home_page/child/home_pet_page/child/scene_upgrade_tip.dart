import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/provider/home_pet_model.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/widgets/tip_anim.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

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
    if (model.petSceneUpgradeTip == PetUpgradeTip.noCoin) {
      widget = _NoTip(tip: S.of(context).not_enough_gold);
      offset = Offset(35.w, -37.w);
    } else if (model.petSceneUpgradeTip == PetUpgradeTip.fullLevel) {
      widget = _FullLevel();
      offset = Offset(38.w, -27.w);
    } else if (model.petSceneUpgradeTip == PetUpgradeTip.noComplete) {
      widget = _NoTip(child: _buildNoComplete(context));
      offset = Offset(35.w, -37.w);
    } else if (model.petSceneUpgradeTip == PetUpgradeTip.guide) {
      widget = _NoTip(tip: S.of(context).petUpgradeGuideText);
      offset = Offset(35.w, -37.w);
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
  
  Widget _buildNoComplete(BuildContext context){
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(text: S.of(context).petUpgradeNoComplete, style: TextStyle(
              fontSize: 12.sp, fontWeight: FontWeight.bold, color: Colors.black
          )),
          TextSpan(text: S.of(context).afterLevels(petCompleteLevel), style: TextStyle(
            fontSize: 12.sp, fontWeight: FontWeight.bold, color: Colors.red,
          )),
        ],
      ),
    );
  }
}

class _NoTip extends StatelessWidget {
  const _NoTip({this.tip, this.child});

  final String? tip;

  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final widget = child ??
        Text(
          tip!,
          style: TextStyle(fontSize: 13.sp, fontWeight: FontWeight.bold),
          textAlign: TextAlign.center,
        );
    return Container(
        width: 172.5.w,
        height: 57.w,
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage(R.assetsImagesIcUpgradeNoCoinTipBg)),
        ),
        alignment: Alignment(0, -0.1),
        padding: EdgeInsets.symmetric(horizontal: 12.w),
        child: widget);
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
