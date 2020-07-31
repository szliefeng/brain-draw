import 'package:bestBrain/model/provider/game_model/game_draw_answer_model.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class GameLevelTitleWidget extends StatefulWidget {
  @override
  _GameLevelTitleWidgetState createState() => _GameLevelTitleWidgetState();
}

class _GameLevelTitleWidgetState extends State<GameLevelTitleWidget> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Selector<GameDrawAnswerModel, String>(
        selector: (context, model) => model.titleExplain,
        builder: (context, title, child) => title.isEmpty
            ? SizedBox(height: 30)
            : Container(
                height: 30,
                alignment: Alignment.center,
                child: Text(
                  title,
                  style: TextStyle(
                      color: Color(0xff2B2B2B),
                      fontSize: 15,
                      fontWeight: getFontWeight(context),
                      fontFamily: getFamilyName(context)),
                ),
              ),
      ),
    );
  }
}
