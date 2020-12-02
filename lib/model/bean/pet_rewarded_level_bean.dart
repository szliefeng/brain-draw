import 'dart:collection';
import 'dart:ui';

import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:flutter/material.dart';

class PetRewardedLevelBean {
  final String petName;
  final String petImage;
  final String petDialogBg;
  final GameProfileBean profileBean;

  const PetRewardedLevelBean({this.petName, this.petImage, this.petDialogBg, this.profileBean});
}

final UnmodifiableListView<PetRewardedLevelBean> petRewardedList = UnmodifiableListView<PetRewardedLevelBean>([
  PetRewardedLevelBean(petName: "pet_1", petImage: "", petDialogBg: 'assets/images/pet_rewarded_glasses_dialog_bg.png', profileBean:   GameProfileBean(["eyeglasses"], "pet_glasses", "assets/pet/pet_glasses_normal.png", RectScope(12, 52, 176, 176), "assets/pet/pet_glasses.png", Color(0xffC0DBE4),isScopeDetection: true, rangeTextColor: Colors.black)),
  PetRewardedLevelBean(petName: "pet_2", petImage: "", petDialogBg: 'assets/images/pet_rewarded_hospital_dialog_bg.png', profileBean:   GameProfileBean(["hospital"], "pet_hospital", "assets/pet/pet_hospital_normal.png", RectScope(58, 72, 246, 246), "assets/pet/pet_hospital.png", Color(0xffDB4F4F),isScopeDetection: true)),
  PetRewardedLevelBean(petName: "pet_3", petImage: "", petDialogBg: 'assets/images/pet_rewarded_kangaroo_dialog_bg.png', profileBean:   GameProfileBean(["kangaroo", "bear"], "pet_kangaroo", "assets/pet/pet_kangaroo_normal.png", RectScope(29, 88, 255, 255), "assets/pet/pet_kangaroo.png", Color(0xffFFBD61),isScopeDetection: true)),
  PetRewardedLevelBean(petName: "pet_4", petImage: "", petDialogBg: 'assets/images/pet_rewarded_key_dialog_bg.png', profileBean:   GameProfileBean(["key"], "pet_key", "assets/pet/pet_key_normal.png", RectScope(105, 45, 246, 246), "assets/pet/pet_key.png", Color(0xffACC9F2),isScopeDetection: true, rangeTextColor: Colors.black)),
  PetRewardedLevelBean(petName: "pet_5", petImage: "", petDialogBg: 'assets/images/pet_rewarded_knife_dialog_bg.png', profileBean:   GameProfileBean(["knife"], "pet_knife", "assets/pet/pet_knife_normal.png", RectScope(40, 53, 255, 255), "assets/pet/pet_knife.png", Color(0xffE0F8FF),isScopeDetection: true, rangeTextColor: Colors.black)),
  PetRewardedLevelBean(petName: "pet_6", petImage: "", petDialogBg: 'assets/images/pet_rewarded_lion_dialog_bg.png', profileBean:   GameProfileBean(["lion"], "pet_lion", "assets/pet/pet_lion_normal.png", RectScope(88, 140, 255, 255), "assets/pet/pet_lion.png", Color(0xffFFBD61),isScopeDetection: true, rangeTextColor: Colors.black)),
  PetRewardedLevelBean(petName: "pet_7", petImage: "", petDialogBg: 'assets/images/pet_rewarded_moustache_dialog_bg.png', profileBean:   GameProfileBean(["moustache", "mosquito"], "pet_moustache", "assets/pet/pet_moustache_normal.png", RectScope(53, 149, 176, 176), "assets/pet/pet_moustache.png", Color(0xff705636),isScopeDetection: true)),
  PetRewardedLevelBean(petName: "pet_8", petImage: "", petDialogBg: 'assets/images/pet_rewarded_passport_dialog_bg.png', profileBean:   GameProfileBean(["passport"], "pet_passport", "assets/pet/pet_passport_normal.png", RectScope(12, 94, 255, 255), "assets/pet/pet_passport.png", Color(0xffE5E5E5),isScopeDetection: true, rangeTextColor: Colors.black)),
  PetRewardedLevelBean(petName: "pet_9", petImage: "", petDialogBg: 'assets/images/pet_rewarded_phone_dialog_bg.png', profileBean:   GameProfileBean(["cell phone"], "pet_cell_phone", "assets/pet/pet_cell_phone_normal.png", RectScope(20, 100, 255, 255), "assets/pet/pet_cell_phone.png", Color(0xffA2BEEB),isScopeDetection: true, rangeTextColor: Colors.black)),
  PetRewardedLevelBean(petName: "pet_10", petImage: "", petDialogBg: 'assets/images/pet_rewarded_screwdriver_dialog_bg.png', profileBean:   GameProfileBean(["screwdriver"], "pet_screwdriver", "assets/pet/pet_screwdriver_normal.png", RectScope(38, 136, 255, 255), "assets/pet/pet_screwdriver.png", Color(0xff3A425E),isScopeDetection: true)),
]);
