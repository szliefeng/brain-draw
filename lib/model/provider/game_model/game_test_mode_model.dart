import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:flutter/material.dart';
import 'package:oktoast/oktoast.dart';

import 'game_config.dart';

class GameTestModeModel extends ChangeNotifier {
late   List resultList;
late   List answer;

late   Uint8List _detectImage;

  Uint8List get detectImage => _detectImage;

late   bool isContains;

  void testCheckResult(BuildContext context, GameProfileBean bean, List recognitions) async {
    if (TEST_DETECT) {
      answer = List.from(bean.answer!);

      resultList = [];
      for (var json in recognitions) {
        var text = await TranslationHelper.translationAnswer(context, json['label']);
        var map = Map.from(json);
        map['label'] += ' -> $text';
        resultList.add(map);
      }

      for (int i = 0; i < answer.length; i++) {
        var text = await TranslationHelper.translationAnswer(context, answer[i]);
        answer[i] += ' -> $text';
      }

      notifyListeners();
    }
  }

  void testShowResult(bool isContains) {
    this.isContains = isContains;
    showToast('$isContains');
    notifyListeners();
  }

  void testDetectImage(ui.Image image) async{
    if (TEST_DETECT) {
      var bytes = await image.toByteData(format: ui.ImageByteFormat.png);
      _detectImage = bytes!.buffer.asUint8List();
      notifyListeners();
    }
  }
}
