import 'dart:io';

import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:flutter/cupertino.dart';
import 'package:path_provider/path_provider.dart';

class UmengLevelHelper {
  static void generateLevel(BuildContext context) async {
    var tempDir = await getTemporaryDirectory();
    File saveFile = File(tempDir.path + '/level.txt');
    StringBuffer sb = StringBuffer();
    for (int i = 0; i < gameNormalList.length; i++) {
      var gameBean = gameNormalList[i];
      var tag;
      if(gameBean is GameProfileBean){
        tag = gameBean.answer[0];
      }else if(gameBean is GameBallsBean){
        tag = 'Ball_${gameBean.levelId}';
      }
      if(tag != null) sb.write("${i + 1},${tag},${await TranslationHelper.translationAnswer(context, tag)}\n");
//      sb.write("${gameBean.umentTag},${await TranslationHelper.translation(context, gameBean.answer[0])}_${i + 1}\n");
    }
    saveFile.writeAsStringSync(sb.toString());
  }
}
