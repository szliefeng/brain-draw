import 'dart:async';
import 'dart:math';
import 'dart:ui';

import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/bean/rich_text_data.dart';
import 'package:bestBrain/model/provider/game_model/game_level_title_model.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/widgets/clipper_shape_border.dart';
import 'package:bestBrain/widgets/rebound_scale_anim.dart';
import 'package:bestBrain/widgets/stroke_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';
import 'package:tuple/tuple.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:bestBrain/utils/supercharged_compat.dart';

class GameLevelTitleWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Selector2<GameModel, GameLevelTitleModel, Tuple5>(
        builder: (_, tuple, child) {
          bool isCorrect = tuple.item1;
          String levelTitle = tuple.item2;
          bool hideLevelTitle = tuple.item3;
          String endTitle = tuple.item4;
          bool showPetTip = tuple.item5;

          if (isCorrect) {
            if (endTitle.isEmpty) return SizedBox.shrink();

            child = Container(
              alignment: Alignment.center,
              child: ReboundScaleAnim(
                beginDuration: Duration.zero,
                child: _LevelTitle(endTitle),
              ),
            );
            // child = Container(
            //   alignment: Alignment.center,
            //   child: _LevelTitle(endTitle),
            // );
          } else {
            if (levelTitle.isEmpty) return SizedBox.shrink();
            if (hideLevelTitle || showPetTip) {
              child = SizedBox.shrink();
            } else {
              child = Container(
                alignment: Alignment.center,
                child: _LevelTitle(levelTitle),
              );
            }
          }

          return AnimatedSwitcher(
            duration: Duration(milliseconds: 350),
            reverseDuration: Duration(milliseconds: 250),
            switchInCurve: Curves.easeOutBack,
            switchOutCurve: Curves.easeOut,
            transitionBuilder: (child, animation) => ScaleTransition(
              scale: animation,
              child: child,
            ),
            child: child,
          );
        },
        selector: (_, gameModel, levelTitleModel) => Tuple5(gameModel.baseGame.isCorrect, levelTitleModel.levelTitle, levelTitleModel.hideLevelTitle, levelTitleModel.endTitle, levelTitleModel.showPetTip),
      ),
    );
  }
}

class GameCartoonWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<GameLevelTitleModel, bool>(
        selector: (context, levelTitleModel) => levelTitleModel.showPetTip,
        builder: (context, isShow, child) => AnimatedSwitcher(
            duration: Duration(milliseconds: 225),
            reverseDuration: Duration(milliseconds: 150),
            switchInCurve: Curves.ease,
            transitionBuilder: (child, animation) => ScaleTransition(
                  scale: animation,
                  child: child,
                  alignment: Alignment.topLeft,
                ),
            child: !isShow
                ? SizedBox.shrink()
                : Container(
                    alignment: Alignment.topLeft,
                    key: ValueKey("$isShow"),
                    child: _CartoonMessage(
                      Provider.of<GameLevelTitleModel>(context, listen: false).currentTipText,
                    ),
                  )));
  }
}

class _LevelTitle extends StatelessWidget {
  final String levelTitle;

  final Key? key;

  const _LevelTitle(this.levelTitle, {this.key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Text(
      levelTitle,
      style: TextStyle(
        fontSize: 18.sp,
      ),
    );
  }
}

// class _LevelTitle extends StatelessWidget {
//   final String clipperPath =
//       "M429.21,5.52c15.76,2.48,24.17,6.67,28.92,12,2.77,3.09,3.11,6.29,3.92,10.08s2.09,8.14,2.57,12.15c-.4,3.36-.6,6.72-1.16,10.08-1.73,10.45-7,19.82-34.25,24.1-10.55,2-26.44,3.34-46.28,4.23-14.24.64-31.64-1.52-49.51-1.26-28.08.42-58.79,3-90.81,3.14l-10.39,0c-14.87-.06-32.6-3.12-47.5-3.18-22-.08-40.88,2.81-61.14,2.47-19-.32-36.57-4.57-51.87-5.44-15-.84-27.63,1.7-36.48,0C16.33,70.91,8,65.48,4,58.81A27.58,27.58,0,0,1,.72,48.08c-.36-2.66.34-4.39,0-7.25C.94,39,.2,36,.4,34.06a48.87,48.87,0,0,1,1.5-8.49,23,23,0,0,1,2.25-5.19C8,13.92,16.32,8.49,35.22,5.52,51,2.51,78.66,1,113.09.28c34.8-.77,72.64.15,114.8,0,14.13-.65,34.9,2.79,38.31,2.8C345.08,3.33,398.05-.44,429.21,5.52Z";
//
//   final String levelTitle;
//
//   final Key key;
//
//   const _LevelTitle(this.levelTitle, {this.key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return Material(
//       color: Colors.white,
//       shape: ClipperShapeBorder(clipperPath, Size(464, 80), borderWidth: 2.w),
//       child: Container(
//         constraints: BoxConstraints(minWidth: min(240.w, MediaQuery.of(context).size.width - 130.w)),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           mainAxisSize: MainAxisSize.min,
//           children: <Widget>[
//             Padding(
//               padding: EdgeInsets.only(left: 10.w, right: 10.w, top: 14.w, bottom: 9.w),
//               child: SizedBox(height: 22.w),
//             ),
//             Flexible(
//               child: Text(
//                 levelTitle,
//                 style: TextStyle(
//                   color: Color(0xff2B2B2B),
//                   fontSize: 14.sp,
//                   height: 0.9.w,
//                   fontWeight: FontWeight.w900
//                 ),
//               ),
//             ),
//             SizedBox(width: 30.w),
//           ],
//         ),
//       ),
//     );
//   }
// }

class _CartoonMessage extends StatelessWidget {
  final String _clipperPath =
      "M109.9875,89.9727 C92.9785,89.6517 77.3385,85.3867 63.6835,84.5197 C58.1925,84.2497 52.6905,84.3187 47.2075,84.7257 C40.9445,85.0957 35.5055,85.4617 31.1145,84.5197 C14.2465,81.5407 6.8145,76.1017 3.2695,69.4187 C1.6235,66.0487 0.6215,62.4017 0.3145,58.6677 C-0.0085,56.0037 0.6165,54.2657 0.3145,51.3967 C0.5105,49.5497 -0.1495,46.5707 0.0315,44.6137 C0.2485,41.7477 0.6975,38.9047 1.3765,36.1097 C1.8415,34.3057 2.5135,32.5587 3.3805,30.9077 C6.8065,24.4327 14.2465,18.9957 31.1145,16.0177 C34.2975,15.3347 38.0225,14.7297 42.2395,14.1977 C41.2505,11.1697 38.4855,4.3687 33.2035,2.7477 C26.3515,0.6437 42.9325,-5.1143 56.2005,10.9097 C56.7285,11.5477 57.1925,12.1397 57.5965,12.6947 C69.7995,11.7707 84.3705,11.1697 100.6255,10.7647 C119.5825,10.2927 139.5585,10.4527 160.8075,10.6197 C174.3625,10.7197 188.4365,10.8197 203.0985,10.7647 C215.7125,10.1187 234.4385,10.7587 237.4805,10.7647 C249.0265,11.4497 300.5725,9.6077 328.3875,15.5807 C342.4615,18.0647 349.9695,22.2607 354.2085,27.5527 C356.6805,30.6467 356.9775,33.8567 357.7085,37.6577 C358.0485,39.4327 358.4855,41.3597 358.8965,43.3247 C359.6815,47.0767 359.8895,50.9287 359.5465,54.7467 C359.3905,56.4747 359.2185,58.2027 358.9635,59.9307 C357.4225,70.3987 352.6945,79.7937 328.3885,84.0857 C318.9725,86.1077 304.7885,87.4337 287.0795,88.3267 C279.5685,88.5147 272.0525,88.3187 264.5615,87.7397 C257.5875,87.3387 250.2775,86.9367 242.8845,87.0587 C217.8195,87.4787 222.5025,87.6747 210.3765,87.4947 C207.7185,87.5047 195.2615,89.9587 191.9515,89.9727 C178.6785,89.9177 177.8535,87.5497 164.5605,87.4947 C155.1395,87.4537 146.3675,88.0957 137.7985,88.7457 C129.4665,89.3737 121.3225,89.9997 112.9595,89.9997 C111.9715,89.9997 110.9815,89.9907 109.9875,89.9727 Z";

  final List<RichTextData> text;

  final Key? key;

  const _CartoonMessage(this.text, {this.key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Color(0xffFFE99F),
      shape: ClipperShapeBorder(_clipperPath, Size(360, 90), borderWidth: 2),
      child: Container(
        padding: EdgeInsets.only(left: 30.w, right: 30.w, top: 14.w, bottom: 9.w),
        child: RichText(
          textAlign: TextAlign.center,
          text: TextSpan(
            children: text.map((data) => TextSpan(text: data.text, style: TextStyle(color: data.color))).toList(),
            style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}

class AreaTipSelector extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<GameLevelTitleModel, bool>(
      builder: (_, isShow, child) => AnimatedSwitcher(
        duration: Duration(milliseconds: 225),
        reverseDuration: Duration(milliseconds: 150),
        switchInCurve: Curves.ease,
        transitionBuilder: (child, animation) => ScaleTransition(
          scale: animation,
          child: child,
          alignment: Alignment.topLeft,
        ),
        child: isShow ? AreaTip() : SizedBox.shrink(),
      ),
      selector: (_, model) => model.showAreaTip,
    );
  }
}

class AreaTip extends StatefulWidget {
  @override
  _AreaTipState createState() => _AreaTipState();
}

class _AreaTipState extends State<AreaTip> {
late   Timer _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(3.seconds, () {
      Provider.of<GameLevelTitleModel>(context, listen: false).hideAreaTips();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 284.w,
      height: 155.w,
      decoration: BoxDecoration(image: DecorationImage(image: AssetImage(R.assetsImagesGameAreaTipBg))),
      child: Stack(
        alignment: Alignment(0.0, 0.24),
        children: [
          Positioned(
            left: 20.w,
            right: 20.w,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Image.asset(R.assetsImagesImgAreaNotLimit, width: 50.w, height: 50.w),
                    SizedBox(width: 14.w),
                    Text(
                      S.of(context).area_not_limit,
                      style: TextStyle(fontSize: 14.sp, color: Colors.black, fontWeight: FontWeight.bold),
                    )
                  ],
                ),
                SizedBox(height: 14.w),
                Row(
                  children: [
                    Image.asset(R.assetsImagesImgAreaLimit, width: 50.w, height: 50.w),
                    SizedBox(width: 14.w),
                    Text(
                      S.of(context).area_limit,
                      style: TextStyle(fontSize: 14.sp, color: Colors.black, fontWeight: FontWeight.bold),
                    )
                  ],
                )
              ],
            ),
          ),
          Positioned(
            right: 5.w,
            top: 14.w,
            child: InkWell(
              splashColor: Colors.transparent,
              highlightColor: Colors.transparent,
              onTap: () {
                Provider.of<GameLevelTitleModel>(context, listen: false).hideAreaTips();
              },
              child: Padding(
                padding: EdgeInsets.all(7.w),
                child: Image.asset(R.assetsImagesIcClose, width: 13.w, height: 13.w),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class PetLeavingTipSelector extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector2<GameLevelTitleModel, GameModel, bool>(
      builder: (_, isShow, child) => AnimatedSwitcher(
        duration: Duration(milliseconds: 225),
        reverseDuration: Duration(milliseconds: 150),
        switchInCurve: Curves.ease,
        transitionBuilder: (child, animation) => ScaleTransition(
          scale: animation,
          child: child,
          alignment: Alignment.topLeft,
        ),
        child: isShow ? _LeavingTip() : SizedBox.shrink(),
      ),
      selector: (_, model, gameModel) => model.showUpgradeSceneTip && gameModel.baseGame.isCorrect,
    );
  }
}

class _LeavingTip extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 181.w,
      height: 83.w,
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      alignment: Alignment(0.0, 0.2),
      decoration: BoxDecoration(image: DecorationImage(image: AssetImage(R.assetsImagesPetLeavingTipBg))),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            S.of(context).help_me_upgrade_my_home,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 12.sp,
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 5.w),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              GestureDetector(
                onTap: () {
                  Provider.of<GameLevelTitleModel>(context, listen: false).agreeUpgradeSceneTips();
                },
                child: Container(
                  width: 57.w,
                  height: 23.w,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(image: DecorationImage(image: AssetImage(R.assetsImagesPetLeavingGo))),
                  child: StrokeTextWidget(
                    text: 'GO',
                    fontSize: 12.sp,
                    strokeWidth: 2.w,
                    fontWeight: FontWeight.w900,
                    fontFamily: '',
                  ),
                ),
              ),
              GestureDetector(
                onTap: () {
                  final gameModel = Provider.of<GameModel>(context, listen: false);
                  Provider.of<GameLevelTitleModel>(context, listen: false).refuseUpgradeSceneTips(
                      onEnd: () => gameModel.petLeaving(),
                  );
                },
                child: Container(
                  width: 57.w,
                  height: 23.w,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(image: DecorationImage(image: AssetImage(R.assetsImagesPetLeavingNo))),
                  child: StrokeTextWidget(
                    text: 'NO',
                    fontSize: 12.sp,
                    strokeWidth: 2.w,
                    fontWeight: FontWeight.w900,
                    fontFamily: '',
                  ),
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}

