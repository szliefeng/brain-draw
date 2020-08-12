import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/provider/game_model/game_draw_answer_model.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:bestBrain/widgets/clipper_path.dart';
import 'package:bestBrain/widgets/slide_transition_x.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tuple/tuple.dart';

class GameLevelTitleWidget extends StatefulWidget {
  @override
  _GameLevelTitleWidgetState createState() => _GameLevelTitleWidgetState();
}

class _GameLevelTitleWidgetState extends State<GameLevelTitleWidget> {
  final String clipperPath =
      "M428.61,5.88c15.76,2.48,24.17,6.66,28.92,12,2.77,3.09,3.1,6.29,3.92,10.08S463.54,36,464,40.06c-.4,3.36-.6,6.72-1.16,10.08-1.73,10.45-7,19.82-34.25,24.1-10.55,2-26.45,3.34-46.28,4.23-14.24.64-31.64-1.53-49.51-1.26-28.08.41-58.79,3-90.81,3.14l-10.39,0c-14.87,0-32.6-3.11-47.5-3.17-22-.09-40.88,2.81-61.14,2.47-19-.32-36.57-4.58-51.87-5.44-15-.84-27.63,1.69-36.48,0-18.9-3-27.23-8.4-31.2-15.07A27.63,27.63,0,0,1,.12,48.44c-.36-2.66.34-4.39,0-7.26.22-1.84-.52-4.81-.32-6.77a48.92,48.92,0,0,1,1.5-8.48,22.34,22.34,0,0,1,2.25-5.19C7.39,14.27,15.72,8.85,34.62,5.88c15.76-3,43.44-4.48,77.87-5.24,34.8-.77,72.63.15,114.8,0,14.13-.65,34.9,2.78,38.31,2.8C344.48,3.68,397.45-.08,428.61,5.88Z";

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ClipPath(
        clipper: ClipperPath(clipperPath, Size(464, 80)),
        child: Selector2<GameDrawAnswerModel, GameModel, Tuple2<String, String>>(
          selector: (context, answerModel, gameModel) => Tuple2(answerModel.titleExplain, gameModel.currentDetectAnswer),
          builder: (context, tuple2, child) => AnimatedSwitcher(
//            duration: const Duration(milliseconds: 800),
//            reverseDuration: const Duration(milliseconds: 250),
//            switchInCurve: const ElasticOutCurve(0.8),
//            transitionBuilder: (child, anim) => ScaleTransition(
//              scale: anim,
//              child: child,
//            ),
            duration: const Duration(milliseconds: 250),
            transitionBuilder: (child, animation) => SlideTransitionX(
              child: child,
              position: animation,
              direction: AxisDirection.up,
              oldMove: true,
            ),
            child: tuple2.item1.isEmpty
                ? SizedBox.shrink()
                : Container(
                    key: ValueKey(tuple2),
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(color: Color(0xFFEBEBEB)),
                    child: RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(children: <TextSpan>[
                        TextSpan(
                          text: tuple2.item2.isEmpty ? tuple2.item1 : S.of(context).titleGuessIs,
                          style: TextStyle(
                            color: Color(0xff2B2B2B),
                            fontSize: 14,
                            height: 0.9,
                            fontWeight: getTitleFontWeight(context),
                            fontFamily: getTitleFamilyName(context),
                          ),
                        ),
                        TextSpan(
                          text: tuple2.item2,
                          style: TextStyle(
                            color: Colors.red,
                            fontSize: 14,
                            height: 0.9,
                            fontWeight: getTitleFontWeight(context),
                            fontFamily: getTitleFamilyName(context),
                          ),
                        ),
                      ]),
                    )),
          ),
        ),
      ),
    );
  }
}
