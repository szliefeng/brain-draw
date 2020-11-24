import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/provider/home_pet_model.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/widgets/tip_anim.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/size_extension.dart';
import 'package:route_observer_mixin/route_observer_mixin.dart';

class PetClothesTip extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<HomePetModel, bool>(
      builder: (_, isShow, child) => isShow ? _GuideClothesTip() : SizedBox.shrink(),
      selector: (_, model) => model.showClothesTip,
    );
  }
}

class _GuideClothesTip extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final model = Provider.of<HomePetModel>(context, listen: false);
    final widget = _GuideTip();
    final offset = Offset(40.w, 113.w);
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
}

class _GuideTip extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 172.5.w,
      height: 59.w,
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(R.assetsImagesIcClothesTipBg)),
      ),
      alignment: Alignment(0, 0.3),
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      child: Text(
        "Here you can change clothes for pets",
        style: TextStyle(fontSize: 13.sp, fontWeight: FontWeight.bold),
        textAlign: TextAlign.center,
      ),
    );
  }
}
