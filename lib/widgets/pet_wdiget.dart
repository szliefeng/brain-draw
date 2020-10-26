import 'dart:math';

import 'package:bestBrain/model/bean/pet_decoration_style.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/r.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class PetWidget extends StatelessWidget {
  final bool showPotFore;

  PetWidget({this.showPotFore = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 233,
      height: 191,
      child: Selector<PetModel, bool>(
        builder: (_, isComplete, child) {
          if (isComplete != true) return SizedBox.shrink();

          return Stack(
            children: <Widget>[
              _Pet(),
              if (showPotFore)
                Align(
                  alignment: Alignment.bottomCenter,
                  child: Transform.translate(
                    offset: Offset(0, 27.5),
                    child: _PotFore(),
                  ),
                ),
            ],
          );
        },
        selector: (_, model) => model.isComplete,
      ),
    );
  }
}

class _Pet extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: <Widget>[
        Positioned(
          bottom: 8.5,
          child: _DecorationImage(
            styleId: PET_ARM,
            width: 233,
          ),
        ),
        Align(
          alignment: Alignment.bottomCenter,
          child: _Body(),
        ),
        Align(
          alignment: Alignment.topCenter,
          child: _DecorationImage(
            styleId: PET_HAT,
            width: 138,
          ),
        ),
        Positioned(
          bottom: 33.5,
          child: _DecorationImage(
            styleId: PET_FACE,
            width: 87,
          ),
        ),
      ],
    );
  }
}

class PetPot extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (_, constraints) {
      var size = min(constraints.maxWidth, constraints.maxHeight);

      return Align(
        alignment: Alignment.topCenter,
        child: Selector<PetModel, String>(
          builder: (_, image, child) => image == null
              ? SizedBox.shrink()
              : Transform.scale(
                  scale: 555 / size,
                  alignment: Alignment.topCenter,
                  child: Image.asset(
                    image,
                    width: size,
                    height: size,
                  ),
                ),
          selector: (_, model) {
            if (model.isComplete == null) return null;

            if (!model.isComplete) {
              return model.level < petSplitLevel ? R.assetsImagesPetEgg : R.assetsImagesPetEggSplit;
            }

            return model.selectDecorationMap[PET_POT]?.image;
          },
        ),
      );
    });
  }
}

class _PotFore extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<PetModel, String>(
      builder: (_, image, child) => image == null
          ? SizedBox.shrink()
          : Image.asset(
              image,
              width: 117.5,
            ),
      selector: (_, model) => model.selectDecorationMap[PET_POT]?.image?.replaceFirst('pet_pot', 'pet_pot_fore'),
    );
  }
}

class _Body extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Image.asset(
      R.assetsImagesPetBodyDef,
      width: 85,
    );
  }
}

class _DecorationImage extends StatelessWidget {
  final String styleId;
  final double width;

  _DecorationImage({@required this.styleId, @required this.width});

  @override
  Widget build(BuildContext context) {
    return Selector<PetModel, String>(
      builder: (_, image, child) => _PetChangeDecorationAnim(
        child: image == null
            ? SizedBox.shrink()
            : Image.asset(
                image,
                key: ValueKey(image),
                width: width,
              ),
      ),
      selector: (_, model) => model.selectDecorationMap[styleId]?.image,
    );
  }
}

class _PetChangeDecorationAnim extends StatelessWidget {
  final Widget child;

  _PetChangeDecorationAnim({@required this.child});

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 250),
      child: child,
    );
  }
}
