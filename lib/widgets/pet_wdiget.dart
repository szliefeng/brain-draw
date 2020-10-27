import 'package:bestBrain/model/bean/pet_decoration_style.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/convert_tablet_size.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class PetWidget extends StatelessWidget {
  final bool showPotFore;

  PetWidget({this.showPotFore = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: convertTableWidth(context, 233),
      height: convertTableWidth(context, 191),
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
                    offset: Offset(0, convertTableWidth(context, 27.5)),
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
          bottom: convertTableWidth(context, 8.5),
          child: _DecorationImage(
            styleId: PET_ARM,
            width: convertTableWidth(context, 233),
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
            width: convertTableWidth(context, 138),
          ),
        ),
        Positioned(
          bottom: convertTableWidth(context, 33.5),
          child: _DecorationImage(
            styleId: PET_FACE,
            width: convertTableWidth(context, 87),
          ),
        ),
      ],
    );
  }
}

class PetPot extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<PetModel, String>(
      builder: (_, image, child) => image == null
          ? SizedBox.shrink()
          : Transform.scale(
              scale: 1.54,
              alignment: Alignment.topCenter,
              child: Image.asset(
                image,
                width: convertTableWidth(context, 360),
                height: convertTableWidth(context, 360),
                fit: BoxFit.cover,
                alignment: Alignment.topCenter,
              ),
            ),
      selector: (_, model) {
        if (model.isComplete == null) return null;

        if (!model.isComplete) {
          if (model.level < petLevelSplit1) {
            return R.assetsImagesPetEgg;
          } else if (model.level < petLevelSplit2) {
            return R.assetsImagesPetEggSplit1;
          } else if (model.level < petLevelSplit3) {
            return R.assetsImagesPetEggSplit2;
          } else {
            return R.assetsImagesPetEggSplit3;
          }
        }

        return model.selectDecorationMap[PET_POT]?.image;
      },
    );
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
              width: convertTableWidth(context, 117.5),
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
      width: convertTableWidth(context, 85),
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
