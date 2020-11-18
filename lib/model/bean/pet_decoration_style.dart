import 'package:bestBrain/r.dart';
import 'package:flutter/material.dart';

const String PET_POT = 'pot';
const String PET_HAT = 'hat';
const String PET_GLASSES = 'glasses';
const String PET_CLOTHES = 'clothes';

class PetDecorationStyle {
  String id;

  String image;

  String icon;

  List<PetDecoration> decorationList;

  PetDecoration get defDecoration => decorationList?.where((element) => element.type == PetDecorationType.DEFAULT)?.first;

  PetDecorationStyle._({this.id, this.image, this.icon, this.decorationList});

  factory PetDecorationStyle.pot({@required List<PetDecoration> decorationList}) => PetDecorationStyle._(
        id: PET_POT,
        image: R.assetsImagesImgPot,
        icon: R.assetsImagesIcPot,
        decorationList: decorationList,
      );

  factory PetDecorationStyle.hat({@required List<PetDecoration> decorationList}) => PetDecorationStyle._(
        id: PET_HAT,
        image: R.assetsImagesImgHat,
        icon: R.assetsImagesIcHat,
        decorationList: decorationList,
      );

  factory PetDecorationStyle.glasses({@required List<PetDecoration> decorationList}) => PetDecorationStyle._(
        id: PET_GLASSES,
        image: R.assetsImagesImgGlasses,
        icon: R.assetsImagesIcGlasses,
        decorationList: decorationList,
      );

  factory PetDecorationStyle.clothes({@required List<PetDecoration> decorationList}) => PetDecorationStyle._(
        id: PET_CLOTHES,
        image: R.assetsImagesImgClothes,
        icon: R.assetsImagesIcClothes,
        decorationList: decorationList,
      );

  PetDecoration getPetDecoration(int petDecorationId) {
    return decorationList?.where((petDecoration) => petDecoration.id == petDecorationId || (petDecorationId == -1 && petDecoration.type == PetDecorationType.DEFAULT))?.first;
  }
}

enum PetDecorationType {
  DEFAULT,
  COIN,
  AD,
}

class PetDecoration {
  int id;

  String icon;

  String image;

  int animIndex;

  PetDecorationType type;

  int coin;

  PetDecoration._({this.id, this.icon, this.image, this.animIndex, this.type, this.coin});

  factory PetDecoration.def({@required int id, @required String icon, String image}) => PetDecoration._(
        id: id,
        icon: icon,
        image: image,
        animIndex: 0,
        type: PetDecorationType.DEFAULT,
        coin: -1,
      );

  factory PetDecoration.coin({@required id, @required String icon, @required String image, @required int animIndex, @required int coin}) => PetDecoration._(
        id: id,
        icon: icon,
        image: image,
        animIndex: animIndex,
        type: PetDecorationType.COIN,
        coin: coin,
      );

  factory PetDecoration.ad({@required id, @required String icon, @required String image, @required int animIndex}) => PetDecoration._(
        id: id,
        icon: icon,
        image: image,
        animIndex: animIndex,
        type: PetDecorationType.AD,
        coin: -1,
      );
}
