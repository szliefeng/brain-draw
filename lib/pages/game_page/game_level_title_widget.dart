import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/provider/game_model/game_draw_answer_model.dart';
import 'package:bestBrain/model/provider/game_model/no_operation_model.dart';
import 'package:bestBrain/model/provider/game_model/game_level_title_model.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:bestBrain/widgets/clipper_shape_border.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tuple/tuple.dart';

class GameLevelTitleWidget extends StatefulWidget {
  @override
  _GameLevelTitleWidgetState createState() => _GameLevelTitleWidgetState();
}

class _GameLevelTitleWidgetState extends State<GameLevelTitleWidget> {
  final String clipperPath =
      "M429.21,5.52c15.76,2.48,24.17,6.67,28.92,12,2.77,3.09,3.11,6.29,3.92,10.08s2.09,8.14,2.57,12.15c-.4,3.36-.6,6.72-1.16,10.08-1.73,10.45-7,19.82-34.25,24.1-10.55,2-26.44,3.34-46.28,4.23-14.24.64-31.64-1.52-49.51-1.26-28.08.42-58.79,3-90.81,3.14l-10.39,0c-14.87-.06-32.6-3.12-47.5-3.18-22-.08-40.88,2.81-61.14,2.47-19-.32-36.57-4.57-51.87-5.44-15-.84-27.63,1.7-36.48,0C16.33,70.91,8,65.48,4,58.81A27.58,27.58,0,0,1,.72,48.08c-.36-2.66.34-4.39,0-7.25C.94,39,.2,36,.4,34.06a48.87,48.87,0,0,1,1.5-8.49,23,23,0,0,1,2.25-5.19C8,13.92,16.32,8.49,35.22,5.52,51,2.51,78.66,1,113.09.28c34.8-.77,72.64.15,114.8,0,14.13-.65,34.9,2.79,38.31,2.8C345.08,3.33,398.05-.44,429.21,5.52Z";

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Selector3<GameDrawAnswerModel, GameLevelTitleModel, NoOperationModel,
          Tuple5<String, String, String, dynamic, int>>(
        selector: (context, answerModel, levelTitleModel, gameDrawTipModel) => Tuple5(
            answerModel.titleExplain,
            levelTitleModel.currentTipText,
            levelTitleModel.currentDetectAnswer,
            levelTitleModel.minErrorIndex,
            gameDrawTipModel.drawStrokeNum),
        builder: (context, tuple5, child) => tuple5.item1.isEmpty
            ? SizedBox.shrink()
            : AnimatedSwitcher(
                duration: Duration(milliseconds: 250),
                transitionBuilder: (child, animation) => ScaleTransition(
                  scale: animation,
                  child: child,
                ),
                child: Material(
                  key: ValueKey("$tuple5"),
                  color: Colors.white,
                  shape: ClipperShapeBorder(clipperPath, Size(464, 80), borderWidth: 2),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      _Area(),
                      Flexible(
                        child: Container(
                          child: RichText(
                            textAlign: TextAlign.center,
                            text: TextSpan(children: <TextSpan>[
                              TextSpan(
                                text: tuple5.item2.isEmpty
                                    ? tuple5.item3.isEmpty ? tuple5.item1 : S.of(context).titleGuessIs
                                    : tuple5.item2,
                                style: TextStyle(
                                  color: Color(0xff2B2B2B),
                                  fontSize: 14,
                                  height: 0.9,
                                  fontWeight: getTitleFontWeight(context),
                                  fontFamily: getTitleFamilyName(context),
                                ),
                              ),
                              TextSpan(
                                text: tuple5.item3.isNotEmpty && tuple5.item2.isEmpty ? tuple5.item3 : "",
                                style: TextStyle(
                                  color: Colors.red,
                                  fontSize: 14,
                                  height: 0.9,
                                  fontWeight: getTitleFontWeight(context),
                                  fontFamily: getTitleFamilyName(context),
                                ),
                              ),
                            ]),
                          ),
                        ),
                      ),
                      SizedBox(width: 37),
                    ],
                  ),
                ),
              ),
      ),
    );
  }
}

class _Area extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Provider.of<GameModel>(context, listen: false).onAnswerTip(),
      highlightColor: Colors.transparent,
      splashColor: Colors.transparent,
      child: Padding(
        padding: EdgeInsets.only(left: 6, top: 9, bottom: 9, right: 9),
        child: Selector<GameModel, bool>(
          selector: (context, model) => model.gameProfile?.isScopeDetection ?? false,
          builder: (context, isScopeDetection, child) => Image.asset(
            isScopeDetection ? R.assetsImagesIcAreaLimit : R.assetsImagesIcAreaNotLimit,
            width: 22,
          ),
        ),
      ),
    );
  }
}
