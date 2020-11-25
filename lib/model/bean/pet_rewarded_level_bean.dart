import 'dart:collection';
import 'dart:ui';

import 'package:bestBrain/model/bean/game_profile_bean.dart';

class PetRewardedLevelBean {
  final String petName;
  final String petImage;
  final GameProfileBean profileBean;

  const PetRewardedLevelBean({this.petName, this.petImage, this.profileBean});
}

final UnmodifiableListView<PetRewardedLevelBean> petRewardedList = UnmodifiableListView<PetRewardedLevelBean>([
  PetRewardedLevelBean(petName: "", petImage: "", profileBean:   GameProfileBean(["wheel", "soccer ball", 'donut', 'circle'], "wheel", "assets/animations/wheel.flr", RectScope(22, 215, 176, 176), "assets/answers/wheel.png", Color(0xff908485),isScopeDetection: true)),
  PetRewardedLevelBean(petName: "", petImage: "", profileBean:   GameProfileBean(["wheel", "soccer ball", 'donut', 'circle'], "wheel", "assets/animations/wheel.flr", RectScope(22, 215, 176, 176), "assets/answers/wheel.png", Color(0xff908485),isScopeDetection: true)),
  PetRewardedLevelBean(petName: "", petImage: "", profileBean:   GameProfileBean(["wheel", "soccer ball", 'donut', 'circle'], "wheel", "assets/animations/wheel.flr", RectScope(22, 215, 176, 176), "assets/answers/wheel.png", Color(0xff908485),isScopeDetection: true)),
  PetRewardedLevelBean(petName: "", petImage: "", profileBean:   GameProfileBean(["wheel", "soccer ball", 'donut', 'circle'], "wheel", "assets/animations/wheel.flr", RectScope(22, 215, 176, 176), "assets/answers/wheel.png", Color(0xff908485),isScopeDetection: true)),
  PetRewardedLevelBean(petName: "", petImage: "", profileBean:   GameProfileBean(["wheel", "soccer ball", 'donut', 'circle'], "wheel", "assets/animations/wheel.flr", RectScope(22, 215, 176, 176), "assets/answers/wheel.png", Color(0xff908485),isScopeDetection: true)),
]);
