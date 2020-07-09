import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/utils/game_helper.dart';
import 'package:bestBrain/utils/image_util.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:flutter/material.dart';
import 'dart:ui' as ui;

import 'package:path_drawing/path_drawing.dart';

class GameDrawAnswerModel extends ChangeNotifier {
  ///答案提示框的画笔
  Paint _rangeBoxPaint;

  ///范围框描边的画笔
  Paint _rangeBoxStrokePaint;

  Paint _answerPaint;

  final GlobalKey paintKey = GlobalKey();

  ///提示答案的image
  ui.Image tipAnswerImage;

  Path rangeBoxPath;

  ui.Paragraph paragraph;

  ///在显示答案提示后，用户再画错该次数则直接显示答案。
  int afterErrorCount = afterAnswerErrorCount;

  ///表示是否显示该题答案
  bool showAnswer = false;

  String translateAnswer;

  GameDrawAnswerModel() {
    _rangeBoxPaint = Paint()
      ..isAntiAlias = true
      ..strokeWidth = 8
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    _rangeBoxStrokePaint = Paint()
      ..isAntiAlias = true
      ..color = Colors.black
      ..strokeWidth = 12
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    _answerPaint = Paint()
      ..isAntiAlias = true
      ..color = Color(0xccffffff);
  }

  void loadRangeBoxImage(GameProfileBean gameProfileBean, BuildContext context) {
    rangeBoxPath = parseSvgPathData(pathRangeBox);
    _initParagraph(gameProfileBean, context);
  }

  Future loadTipAnswer(GameProfileBean gameProfileBean) async {
    Future.delayed(Duration(milliseconds: 500), () async {
      tipAnswerImage?.dispose();
      tipAnswerImage = null;
      tipAnswerImage = await ImageUtils.getImageAsset(gameProfileBean.tipAnswer);
      notifyListeners();
    });
    //加载下一关时重置该次数
    afterErrorCount = afterAnswerErrorCount;
    showAnswer = false;
    notifyListeners();
  }

  void _initParagraph(GameProfileBean gameProfileBean, BuildContext context) async {
    translateAnswer = await TranslationHelper.translation(context, gameProfileBean.answer[0]);
    ui.ParagraphBuilder pb = ui.ParagraphBuilder(ui.ParagraphStyle(
      textAlign: TextAlign.center,
      fontFamily: getFamilyName(context),
      fontSize: 18,
    ))
      ..pushStyle(ui.TextStyle(color: gameProfileBean.rangeTextColor))
      ..addText(translateAnswer);
    ui.ParagraphConstraints pc = ui.ParagraphConstraints(width: translateAnswer.length * 12.0);
    paragraph = pb.build()..layout(pc);
  }

  void drawRange(ui.Canvas canvas, GameModel gameModel) {
    if (gameModel?.gameProfile != null && gameModel?.hintCount == 0 && !showAnswer) {
      var gameSize = gameModel.gameEffectKey.currentContext.size;
      var conversionRect = GameHelper.conversionRect(gameModel.gameProfile.rectScope, gameSize);
      var offsetRect = GameHelper.globalKeyOffsetRect(gameModel.gameEffectKey, paintKey, conversionRect);

      var textWidth = translateAnswer.length * 12.0;

      canvas.drawRRect(
          RRect.fromRectAndRadius(
              Rect.fromLTWH(offsetRect.left + offsetRect.width / 2 - textWidth / 2 - 2, offsetRect.top - 28 - 2,
                  textWidth + 4, 30 + 4.0),
              Radius.circular(5)),
          Paint()
            ..style = PaintingStyle.fill
            ..color = Colors.black);

      canvas.drawRRect(
          RRect.fromRectAndRadius(
              Rect.fromLTWH(offsetRect.left + offsetRect.width / 2 - textWidth / 2, offsetRect.top - 28, textWidth, 30),
              Radius.circular(5)),
          Paint()
            ..style = PaintingStyle.fill
            ..color = gameModel.gameProfile.drawColor);
      canvas.drawParagraph(
          paragraph, Offset(offsetRect.left + offsetRect.width / 2 - textWidth / 2, offsetRect.top - 28));

      var matrix4 = Matrix4.identity();
      matrix4.translate(offsetRect.left, offsetRect.top);
      matrix4.scale(offsetRect.width / 520, offsetRect.height / 520);
      var transform = rangeBoxPath.transform(matrix4.storage);
      canvas.drawPath(transform, _rangeBoxStrokePaint);
      canvas.drawPath(transform, _rangeBoxPaint..color = gameModel.gameProfile.drawColor);
    }
  }

  ///TODO 当前版本在第一个提示之后如果画错3次则直接显示
  void drawAnswer(ui.Canvas canvas, GameModel gameModel) {
    if (tipAnswerImage != null &&
        gameModel?.gameStatus != GameStatus.correct &&
        (gameModel?.customsPass == 0 || (afterErrorCount == 0 && showAnswer))) {
      var gameSize = gameModel.gameEffectKey.currentContext.size;
      var conversionRect = GameHelper.conversionRect(gameModel.gameProfile.rectScope, gameSize);
      var offsetRect = GameHelper.globalKeyOffsetRect(gameModel.gameEffectKey, paintKey, conversionRect);
      Rect dstRect;
      if (offsetRect.width > offsetRect.height) {
        dstRect = Rect.fromLTWH(offsetRect.left + (offsetRect.width - offsetRect.height) / 2, offsetRect.top,
            offsetRect.height, offsetRect.height);
      } else {
        dstRect = Rect.fromLTWH(offsetRect.left, offsetRect.top + (offsetRect.height - offsetRect.width) / 2,
            offsetRect.width, offsetRect.width);
      }
      canvas.drawImageRect(
          tipAnswerImage,
          Rect.fromLTWH(0, 0, tipAnswerImage.width.toDouble(), tipAnswerImage.height.toDouble()),
          Rect.fromLTWH(dstRect.left, dstRect.top, dstRect.width, dstRect.height),
          _answerPaint);
    }
  }

  ///减少次数
  void reduceAfterErrorCount() {
    if (afterErrorCount > 0) {
      afterErrorCount--;
      debugPrint("afterErrorCount --> $afterErrorCount");
      //每次减少后都要刷新一次，以使得在次数为0时正好显示
      notifyListeners();
    }
  }
}
