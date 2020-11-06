import 'package:bestBrain/r.dart';
import 'package:flutter/material.dart';

const String PET_POT = 'pot';
const String PET_ARM = 'arm';
const String PET_FACE = 'face';
const String PET_HAT = 'hat';
const String PET_GLASSES = 'glasses';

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

  factory PetDecorationStyle.arm({@required List<PetDecoration> decorationList}) => PetDecorationStyle._(
        id: PET_ARM,
        image: R.assetsImagesImgArm,
        icon: R.assetsImagesIcArm,
        decorationList: decorationList,
      );

  factory PetDecorationStyle.face({@required List<PetDecoration> decorationList}) => PetDecorationStyle._(
        id: PET_FACE,
        image: R.assetsImagesImgFace,
        icon: R.assetsImagesIcFace,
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
    image: R.assetsImagesImgFace,
    icon: R.assetsImagesIcFace,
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

  PetDecorationType type;

  int coin;

  PetDecoration._({this.id, this.icon, this.image, this.type, this.coin});

  factory PetDecoration.def({@required int id, @required String icon, String image}) => PetDecoration._(
        id: id,
        icon: icon,
        image: image,
        type: PetDecorationType.DEFAULT,
        coin: -1,
      );

  factory PetDecoration.coin({@required id, @required String icon, @required String image, @required int coin}) => PetDecoration._(
        id: id,
        icon: icon,
        image: image,
        type: PetDecorationType.COIN,
        coin: coin,
      );

  factory PetDecoration.ad({@required id, @required String icon, @required String image}) => PetDecoration._(
        id: id,
        icon: icon,
        image: image,
        type: PetDecorationType.AD,
        coin: -1,
      );
}
