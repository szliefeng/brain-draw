import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/pages/game_page/game_helper.dart';

class MultipleAnswerModel {
  GameModel? _model;

late   MultipleAnswer? _multipleAnswer;

  MultipleAnswer? get multipleAnswer => _multipleAnswer;

  MultipleAnswerModel(this._model);

  set multipleAnswer(MultipleAnswer? multipleAnswer) {
    this._multipleAnswer = multipleAnswer;
  }

  ///检查多答案
  bool checkMultipleAnswer(bool isContainer, List result) {
    //每次识别的时候都置为null
    clearMultipleAnswer();

    var answers = _model!.gameProfile!.multiAnswers;
    //当默认答案不正确、并且该题是多答案。
    if (!isContainer && answers != null) {
      for (int i = 0; i < answers.length; i++) {
        if (GameHelper.isContainsAnswer(result, answers[i].answer!)) {
          _multipleAnswer = answers[i];
          return true;
        }
      }
    }
    return isContainer;
  }

  void clearMultipleAnswer() {
    _multipleAnswer = null;
  }

  void dispose(){
    _model = null;
  }
}
