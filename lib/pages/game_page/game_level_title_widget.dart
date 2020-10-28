import 'dart:math';

import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/game_model/game_draw_answer_model.dart';
import 'package:bestBrain/model/provider/game_model/game_draw_tip_model.dart';
import 'package:bestBrain/model/provider/game_model/game_level_title_model.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/model/provider/remote_config_model.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:bestBrain/widgets/clipper_shape_border.dart';
import 'package:bestBrain/widgets/stroke_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tuple/tuple.dart';

class GameLevelTitleWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector4<GameDrawAnswerModel, GameLevelTitleModel, GameDrawTipModel, GlobalModel,
            Tuple7<String, String, String, dynamic, int, bool, bool>>(
        selector: (context, answerModel, levelTitleModel, gameDrawTipModel, globalModel) => Tuple7(
            answerModel.titleExplain,
            levelTitleModel.currentTipText,
            levelTitleModel.currentDetectAnswer,
            levelTitleModel.minErrorIndex,
            gameDrawTipModel.drawStrokeNum,
            globalModel.isShowCartoon,
            levelTitleModel.hideLevelTitle),
        builder: (context, tuple, child) => tuple.item1.isEmpty
            ? SizedBox.shrink()
            : AnimatedSwitcher(
                duration: Duration(milliseconds: 350),
                reverseDuration: Duration(milliseconds: 250),
                switchInCurve: Curves.easeOutBack,
                switchOutCurve: Curves.easeOut,
                transitionBuilder: (child, animation) => ScaleTransition(
                      scale: animation,
                      child: child,
                    ),
                child: ((tuple.item2.isEmpty && tuple.item3.isEmpty) || !tuple.item6) && !tuple.item7
                    ? Container(
                        alignment: Alignment.center,
                        child: _LevelTitle(
                          tuple.item1,
                        ),
                      )
                    : SizedBox.shrink()));
  }
}

class GameCartoonWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector4<GameDrawAnswerModel, GameLevelTitleModel, GameDrawTipModel, GlobalModel,
            Tuple6<String, String, String, dynamic, int, bool>>(
        selector: (context, answerModel, levelTitleModel, gameDrawTipModel, globalModel) => Tuple6(
            answerModel.titleExplain,
            levelTitleModel.currentTipText,
            levelTitleModel.currentDetectAnswer,
            levelTitleModel.minErrorIndex,
            gameDrawTipModel.drawStrokeNum,
            globalModel.isShowCartoon),
        builder: (context, tuple, child) => AnimatedSwitcher(
            duration: Duration(milliseconds: 225),
            reverseDuration: Duration(milliseconds: 150),
            switchInCurve: Curves.ease,
            transitionBuilder: (child, animation) => ScaleTransition(
                  scale: animation,
                  child: child,
                  alignment: Alignment.topLeft,
                ),
            child: (tuple.item2.isEmpty && tuple.item3.isEmpty) || tuple.item1.isEmpty || !tuple.item6
                ? SizedBox.shrink()
                : Container(
                    alignment: Alignment.topLeft,
                    key: ValueKey("$tuple"),
                    child: _CartoonMessage(
                      Tuple2(tuple.item2, tuple.item3),
                    ),
                  )));
  }
}

class _LevelTitle extends StatelessWidget {
  final String clipperPath =
      "M429.21,5.52c15.76,2.48,24.17,6.67,28.92,12,2.77,3.09,3.11,6.29,3.92,10.08s2.09,8.14,2.57,12.15c-.4,3.36-.6,6.72-1.16,10.08-1.73,10.45-7,19.82-34.25,24.1-10.55,2-26.44,3.34-46.28,4.23-14.24.64-31.64-1.52-49.51-1.26-28.08.42-58.79,3-90.81,3.14l-10.39,0c-14.87-.06-32.6-3.12-47.5-3.18-22-.08-40.88,2.81-61.14,2.47-19-.32-36.57-4.57-51.87-5.44-15-.84-27.63,1.7-36.48,0C16.33,70.91,8,65.48,4,58.81A27.58,27.58,0,0,1,.72,48.08c-.36-2.66.34-4.39,0-7.25C.94,39,.2,36,.4,34.06a48.87,48.87,0,0,1,1.5-8.49,23,23,0,0,1,2.25-5.19C8,13.92,16.32,8.49,35.22,5.52,51,2.51,78.66,1,113.09.28c34.8-.77,72.64.15,114.8,0,14.13-.65,34.9,2.79,38.31,2.8C345.08,3.33,398.05-.44,429.21,5.52Z";

  final String levelTitle;

  final Key key;

  const _LevelTitle(this.levelTitle, {this.key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      shape: ClipperShapeBorder(clipperPath, Size(464, 80), borderWidth: 2),
      child: Container(
        constraints: BoxConstraints(minWidth: min(240, MediaQuery.of(context).size.width - 130)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Padding(
              padding: EdgeInsets.only(left: 10, right: 10, top: 14, bottom: 9),
              child: SizedBox(height: 22),
            ),
            Flexible(
              child: Text(
                levelTitle,
                style: TextStyle(
                  color: Color(0xff2B2B2B),
                  fontSize: 14,
                  height: 0.9,
                  fontWeight: getTitleFontWeight(context),
                  fontFamily: getTitleFamilyName(context),
                ),
              ),
            ),
            _CountdownHide(),
          ],
        ),
      ),
    );
  }
}

class _CartoonMessage extends StatelessWidget {
  final String _clipperPath =
      "M109.9875,89.9727 C92.9785,89.6517 77.3385,85.3867 63.6835,84.5197 C58.1925,84.2497 52.6905,84.3187 47.2075,84.7257 C40.9445,85.0957 35.5055,85.4617 31.1145,84.5197 C14.2465,81.5407 6.8145,76.1017 3.2695,69.4187 C1.6235,66.0487 0.6215,62.4017 0.3145,58.6677 C-0.0085,56.0037 0.6165,54.2657 0.3145,51.3967 C0.5105,49.5497 -0.1495,46.5707 0.0315,44.6137 C0.2485,41.7477 0.6975,38.9047 1.3765,36.1097 C1.8415,34.3057 2.5135,32.5587 3.3805,30.9077 C6.8065,24.4327 14.2465,18.9957 31.1145,16.0177 C34.2975,15.3347 38.0225,14.7297 42.2395,14.1977 C41.2505,11.1697 38.4855,4.3687 33.2035,2.7477 C26.3515,0.6437 42.9325,-5.1143 56.2005,10.9097 C56.7285,11.5477 57.1925,12.1397 57.5965,12.6947 C69.7995,11.7707 84.3705,11.1697 100.6255,10.7647 C119.5825,10.2927 139.5585,10.4527 160.8075,10.6197 C174.3625,10.7197 188.4365,10.8197 203.0985,10.7647 C215.7125,10.1187 234.4385,10.7587 237.4805,10.7647 C249.0265,11.4497 300.5725,9.6077 328.3875,15.5807 C342.4615,18.0647 349.9695,22.2607 354.2085,27.5527 C356.6805,30.6467 356.9775,33.8567 357.7085,37.6577 C358.0485,39.4327 358.4855,41.3597 358.8965,43.3247 C359.6815,47.0767 359.8895,50.9287 359.5465,54.7467 C359.3905,56.4747 359.2185,58.2027 358.9635,59.9307 C357.4225,70.3987 352.6945,79.7937 328.3885,84.0857 C318.9725,86.1077 304.7885,87.4337 287.0795,88.3267 C279.5685,88.5147 272.0525,88.3187 264.5615,87.7397 C257.5875,87.3387 250.2775,86.9367 242.8845,87.0587 C217.8195,87.4787 222.5025,87.6747 210.3765,87.4947 C207.7185,87.5047 195.2615,89.9587 191.9515,89.9727 C178.6785,89.9177 177.8535,87.5497 164.5605,87.4947 C155.1395,87.4537 146.3675,88.0957 137.7985,88.7457 C129.4665,89.3737 121.3225,89.9997 112.9595,89.9997 C111.9715,89.9997 110.9815,89.9907 109.9875,89.9727 Z";

  final Tuple2<String, String> tuple2;

  final Key key;

  const _CartoonMessage(this.tuple2, {this.key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Color(0xffFFE99F),
      shape: ClipperShapeBorder(_clipperPath, Size(360, 90), borderWidth: 2),
      child: Container(
        padding: EdgeInsets.only(left: 30, right: 30, top: 14, bottom: 9),
        child: RichText(
          textAlign: TextAlign.center,
          text: TextSpan(children: <TextSpan>[
            TextSpan(
              text: tuple2.item1.isEmpty ? tuple2.item2.isEmpty ? "" : S.of(context).titleGuessIs : tuple2.item1,
              style: TextStyle(
                color: Color(0xff2B2B2B),
                fontSize: 14,
                fontWeight: getTitleFontWeight(context),
                fontFamily: getTitleFamilyName(context),
              ),
            ),
            TextSpan(
              text: tuple2.item2.isNotEmpty && tuple2.item1.isEmpty ? tuple2.item2 : "",
              style: TextStyle(
                color: Colors.red,
                fontSize: 14,
                fontWeight: getTitleFontWeight(context),
                fontFamily: getTitleFamilyName(context),
              ),
            ),
          ]),
        ),
      ),
    );
  }
}

class AreaIcon extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Provider.of<GameModel>(context, listen: false).onAnswerTip(),
      highlightColor: Colors.transparent,
      splashColor: Colors.transparent,
      child: SafeArea(
        child: Selector2<GameModel, RemoteConfigModel, bool>(
          selector: (context, model, remoteModel) =>
              model.gameProfile?.isScopeDetection == null || model.isGameStatusCorrect || remoteModel.areaLimit == 1,
          builder: (context, isScopeDetection, child) => isScopeDetection
              ? SizedBox(height: 37, width: 37)
              : Image.asset(
                  Provider.of<GameModel>(context, listen: false).gameProfile.isScopeDetection
                      ? R.assetsImagesGameAreaOffPic
                      : R.assetsImagesGameAreaOnPic,
                  width: 37,
                ),
        ),
      ),
    );
  }
}

class _CountdownHide extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<GameLevelTitleModel, Tuple2<bool, int>>(
      selector: (context, model) => Tuple2(model.hideLevelTitle, model.countTimer),
      builder: (context, tuple, child) => !tuple.item1 && tuple.item2 != null
          ? Container(
              margin: EdgeInsets.symmetric(horizontal: 10),
              width: 57,
              height: 29,
              decoration: BoxDecoration(image: DecorationImage(image: AssetImage(R.assetsImagesGameLevelCountDownBg))),
              alignment: Alignment.center,
              child: StrokeTextWidget(
                text: "${tuple.item2}s",
                fontSize: 12,
              ),
            )
          : SizedBox(
              width: 30,
            ),
    );
  }
}
