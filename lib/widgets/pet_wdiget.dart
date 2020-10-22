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
      child: Stack(
        children: <Widget>[
          Selector<PetModel, bool>(
            builder: (_, isComplete, child) {
              if (isComplete == null) return SizedBox.shrink();

              return isComplete ? _Pet() : _BeforeUpgradePet();
            },
            selector: (_, model) => model.isComplete,
          ),
          if (showPotFore)
            Align(
              alignment: Alignment.bottomCenter,
              child: Transform.translate(
                offset: Offset(0, 8.5),
                child: _PotFore(),
              ),
            ),
        ],
      ),
    );
  }
}

class _BeforeUpgradePet extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ClipRect(
      child: Transform.translate(
        offset: Offset(0, 110),
        child: _Pet(),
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
    return Selector<PetModel, String>(
      builder: (_, image, child) => _PetChangeDecorationAnim(
        child: image == null
            ? SizedBox.shrink()
            : Image.asset(
                image,
                key: ValueKey(image),
                width: double.infinity,
                height: double.infinity,
                alignment: Alignment(0, -0.178),
                fit: BoxFit.cover,
              ),
      ),
      selector: (_, model) => model.selectDecorationMap[PET_POT]?.image,
    );
  }
}

class _PotFore extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<PetModel, String>(
      builder: (_, image, child) => _PetChangeDecorationAnim(
        child: image == null
            ? SizedBox.shrink()
            : Image.asset(
                image,
                key: ValueKey(image),
                width: 103,
              ),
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
