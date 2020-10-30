import 'package:bestBrain/model/bean/pet_decoration_style.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/convert_tablet_size.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tuple/tuple.dart';

class PetWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: convertTableWidth(context, 233),
      height: convertTableWidth(context, 191),
      child: Stack(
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
      ),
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
