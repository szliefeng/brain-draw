import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/provider/home_pet_model.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/widgets/tip_anim.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/size_extension.dart';
import 'package:route_observer_mixin/route_observer_mixin.dart';

class ClothesUpgradeTip extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<HomePetModel, bool>(
      builder: (_, isShow, child) => isShow ? _ClothesTip() : SizedBox.shrink(),
      selector: (_, model) => model.showClothesTip,
    );
  }
}

class _ClothesTip extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final model = Provider.of<HomePetModel>(context, listen: false);
    final offset = Offset(40.w, 113.w);
    var widget;
    if (model.petDecorationTip == PetUpgradeTip.noCoin) {
      widget = _Tip(tip: S.of(context).not_enough_gold);
    } else if (model.petDecorationTip == PetUpgradeTip.fullLevel) {
      widget = _FullTip();
    } else if (model.petDecorationTip == PetUpgradeTip.noComplete) {
      widget = _Tip(child: _buildNoComplete(context));
    } else if (model.petDecorationTip == PetUpgradeTip.guide) {
      widget = _Tip(tip: S.of(context).petClothesGuideTip);
    }
    return Transform.translate(
      offset: offset,
      child: TipAnim(
        child: widget,
        alignment: Alignment(-0.9, -1),
        onUpdateController: (controller) => model.setClothesTipController(controller),
        onDismiss: () => model.logic.hideClothesTip(),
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

class _Tip extends StatelessWidget {
  const _Tip({this.tip, this.child});

  final String tip;

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final widget = child ??
        Text(
          tip,
          style: TextStyle(fontSize: 13.sp, fontWeight: FontWeight.bold),
          textAlign: TextAlign.center,
        );

    return Container(
      width: 172.5.w,
      height: 59.w,
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(R.assetsImagesIcClothesTipBg)),
      ),
      alignment: Alignment(0.0, 0.1),
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      child: widget,
    );
  }
}

class _FullTip extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 112.w,
      height: 47.w,
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(R.assetsImagesIcClothesFullLevelBg)),
      ),
      alignment: Alignment(0, 0.1),
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      child: Text(
        S.of(context).fullLevel,
        style: TextStyle(fontSize: 13.sp, fontWeight: FontWeight.bold),
        textAlign: TextAlign.center,
      ),
    );
  }
}
