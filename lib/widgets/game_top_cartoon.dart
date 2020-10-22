import 'dart:math';

import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/widgets/pet_wdiget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class GameTopCartoon extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Selector<GlobalModel, bool>(
        selector: (context, model) => model.isShowCartoon,
        builder: (context, isShowCartoon, child) => isShowCartoon
            ? Transform.translate(
                offset: Offset(-35, -10),
                child: Transform.scale(
                  scale: 0.5,
                  alignment: Alignment.topLeft,
                  child: Transform.rotate(
                    angle: pi / 8,
                    child: Container(
                      child: PetWidget(),
                    ),
                  ),
                ),
              )
            : SizedBox.shrink(),
      ),
    );
  }
}
