import 'dart:math';

import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/r.dart';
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
            ? Selector<PetModel, bool>(
                builder: (_, isComplete, child) {
                  if(isComplete == null) return SizedBox.shrink();

                  return isComplete ? _Pet() : _DefCartoon();
                },
                selector: (_, model) => model.isComplete,
              )
            : SizedBox.shrink(),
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
        scale: 0.5,
        alignment: Alignment.topLeft,
        child: Transform.rotate(
          angle: pi / 8,
          child: Container(
            child: PetWidget(),
          ),
        ),
      ),
    );
  }
}

class _DefCartoon extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(left: 6.5, top: 10),
      child: Image.asset(
        R.assetsImagesIcGameCartoonDef,
        width: 82,
      ),
    );
  }
}
