import 'package:bestBrain/r.dart';
import 'package:flutter/material.dart';

class PetDecorationStyle {
  String id;

  String image;

  String icon;

  List<PetDecoration> decorationList;

  PetDecorationStyle._({this.id, this.image, this.icon, this.decorationList});

  factory PetDecorationStyle.pot({@required List<PetDecoration> decorationList}) => PetDecorationStyle._(
        id: 'pot',
        image: R.assetsImagesImgPot,
        icon: R.assetsImagesIcPot,
        decorationList: decorationList,
      );

  factory PetDecorationStyle.body({@required List<PetDecoration> decorationList}) => PetDecorationStyle._(
        id: 'body',
        image: R.assetsImagesImgBody,
        icon: R.assetsImagesIcBody,
        decorationList: decorationList,
      );

  factory PetDecorationStyle.face({@required List<PetDecoration> decorationList}) => PetDecorationStyle._(
        id: 'face',
        image: R.assetsImagesImgFace,
        icon: R.assetsImagesIcFace,
        decorationList: decorationList,
      );

  factory PetDecorationStyle.hat({@required List<PetDecoration> decorationList}) => PetDecorationStyle._(
        id: 'hat',
        image: R.assetsImagesImgHat,
        icon: R.assetsImagesIcHat,
        decorationList: decorationList,
      );
}

enum PetDecorationType {
  DEFAULT,
  COIN,
  AD,
}

class PetDecoration {
  int id;

  String icon;

  PetDecorationType type;

  int coin;

  PetDecoration._({this.id, this.icon, this.type, this.coin});

  factory PetDecoration.def({@required int id, @required String icon}) => PetDecoration._(
        id: id,
        icon: icon,
        type: PetDecorationType.DEFAULT,
        coin: -1,
      );

  factory PetDecoration.coin({@required id, @required String icon, @required int coin}) => PetDecoration._(
        id: id,
        icon: icon,
        type: PetDecorationType.COIN,
        coin: coin,
      );

  factory PetDecoration.ad({@required id, @required String icon}) => PetDecoration._(
        id: id,
        icon: icon,
        type: PetDecorationType.AD,
        coin: -1,
      );
}
