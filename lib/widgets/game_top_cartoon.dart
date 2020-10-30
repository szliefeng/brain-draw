import 'dart:math';

import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/utils/convert_tablet_size.dart';
import 'package:bestBrain/widgets/pet_wdiget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tuple/tuple.dart';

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
      offset: Offset(-35, -10),
      child: Transform.scale(
        scale: convertTabletScale(0.5, scale: 0.5),
        alignment: Alignment.topLeft,
        child: Transform.rotate(
          angle: pi / 8,
          child: InkWell(
            splashColor: Colors.transparent,
            highlightColor: Colors.transparent,
            onTap: () => PageConfig.instance.popToHomePetEdit(context),
            child: PetWidget(),
          ),
        ),
      ),
    );
  }
}
