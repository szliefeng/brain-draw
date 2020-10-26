import 'dart:math';

import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/convert_tablet_size.dart';
import 'package:bestBrain/widgets/pet_wdiget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tuple/tuple.dart';

class GameTopCartoon extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Selector<GlobalModel, bool>(
        selector: (context, model) => model.isShowCartoon,
        builder: (context, isShowCartoon, child) => isShowCartoon
            ? Selector<PetModel, Tuple2>(
                builder: (_, tuple, child) {
                  var isComplete = tuple.item1;
                  var level = tuple.item2;

                  if (isComplete == null) return SizedBox.shrink();

                  Widget child;

                  if (isComplete) {
                    child = _Pet();
                  } else if (level < petSplitLevel) {
                    child = _DefCartoon(R.assetsImagesGamePetEgg);
                  } else {
                    child = _DefCartoon(R.assetsImagesGamePetEggSplit);
                  }

                  return AnimatedSwitcher(
                    duration: const Duration(milliseconds: 250),
                    child: child,
                  );
                },
                selector: (_, model) => Tuple2(model.isComplete, model.level),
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
        scale: convertTabletScale(0.5, scale: 0.5),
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
  final String image;

  _DefCartoon(this.image) : super(key: ValueKey(image));

  @override
  Widget build(BuildContext context) {
    return Transform.translate(
      offset: Offset(-30, 0),
      child: Container(
        width: 232,
        height: 191,
        alignment: Alignment.topLeft,
        child: Image.asset(
          image,
          width: 93,
        ),
      ),
    );
  }
}
