import 'package:bestBrain/model/bean/pet_decoration_style.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/tablet_size_extension.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'pet.dart';

class PetWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Transform.translate(
      offset: Offset(0, 95.tws_1_5),
      child: Container(
        width: 360.tws_1_5,
        height: 360.tws_1_5,
        child: Pet(),
      ),
    );

    return Container(
      width: 360.tws_1_5,
      height: 360.tws_1_5,
      child: Stack(
        alignment: Alignment.center,
        overflow: Overflow.visible,
        children: <Widget>[
          Align(
            alignment: Alignment.bottomCenter,
            child: _Body(),
          ),
          Align(
            alignment: Alignment.topCenter,
            child: Transform.translate(
              offset: Offset(0, -33.5.tws_1_5),
              child: _DecorationImage(
                styleId: PET_HAT,
                width: 145.tws_1_5,
              ),
            ),
          ),
          Positioned(
            top: 25.tws_1_5,
            child: _DecorationImage(
              styleId: PET_GLASSES,
              width: 145.tws_1_5,
            ),
          ),
          Positioned(
            top: 148.tws_1_5,
            child: _DecorationImage(
              styleId: PET_CLOTHES,
              width: 386.tws_1_5,
            ),
          ),
        ],
      ),
    );
  }
}

class _Body extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Transform.scale(
      scale: 1.54,
      alignment: Alignment.topCenter,
      child: Image.asset(
        R.assetsImagesPetBodyDef,
        width: 360.tws_1_5,
      ),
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
      builder: (_, image, child) => AnimatedSwitcher(
        duration: const Duration(milliseconds: 250),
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
