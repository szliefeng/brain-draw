import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/widgets/pet_anim_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/size_extension.dart';
import 'package:provider/provider.dart';
import 'package:tuple/tuple.dart';

import 'pet_anim_controller.dart';

class GameTopCartoon extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Selector2<PetModel, GlobalModel, Tuple2>(
        builder: (_, tuple, child) {
          var isComplete = tuple.item1;
          var isShowCartoon = tuple.item2;

          if (isComplete != true || !isShowCartoon) {
            return SizedBox.shrink();
          } else {
            return _Pet();
          }
        },
        selector: (_, model, globalModel) => Tuple2(model.isComplete, globalModel.isShowCartoon),
      ),
    );
  }
}

class _Pet extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Transform.translate(
      offset: Offset(-10.w, 0),
      child: Stack(
        overflow: Overflow.visible,
        children: <Widget>[
          Image.asset(
            R.assetsImagesIcGamePetPotDef,
            width: 101.w,
            height: 101.w,
          ),
          Positioned(
            left: 18.w,
            child: Transform.translate(
              offset: Offset(0, -19.w),
              child: Container(
                width: 64.8.w,
                height: 101.w,
                child: PetAnimWidget(
                  controller: PetDuckAnimController(Provider.of<PetModel>(context, listen: false), wave: false),
                ),
              ),
            ),
          ),
          InkWell(
            splashColor: Colors.transparent,
            highlightColor: Colors.transparent,
            onTap: () => PageConfig.instance.popToHomePetEdit(context),
            child: Image.asset(
              R.assetsImagesIcGamePetPotForeDef,
              width: 101.w,
              height: 101.w,
            ),
          ),
        ],
      ),
    );
  }
}
