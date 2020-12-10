import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/game_model/game_draw_tip_model.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/size_extension.dart';

class GameHintTipWidget extends StatefulWidget {
  @override
  _GameHintTipWidgetState createState() => _GameHintTipWidgetState();
}

class _GameHintTipWidgetState extends State<GameHintTipWidget> {
  @override
  Widget build(BuildContext context) {
    return Selector<GameDrawTipModel, bool>(
      selector: (context, model) => model.isNoMoreTip,
      builder: (context, isNoTip, child) => Visibility(
        visible: isNoTip,
        child: Container(
          width: 141.w,
          height: 60.w,
          alignment: Alignment(0, -0.2),
          decoration: BoxDecoration(image: DecorationImage(image: AssetImage(R.assetsImagesNoMoreTips))),
          child: Text(
            S.of(context).noMoreTips,
            style: TextStyle(
                fontWeight: getFontWeight(context),
                fontFamily: getFamilyName(context),
                fontSize: 16.sp,
                color: Colors.black),
          ),
        ),
      ),
    );
  }
}

class GameDrawTipWidget extends StatefulWidget {
  @override
  _GameDrawTipWidgetState createState() => _GameDrawTipWidgetState();
}

class _GameDrawTipWidgetState extends State<GameDrawTipWidget> {
  String _getTip(DrawTipStatus status) {
    if (status == DrawTipStatus.wrong) {
      return S.of(context).wrongAnswer;
    } else if (status == DrawTipStatus.correctButLocationWrong) {
      return S.of(context).correctButWrongLocation;
    }
    return "";
  }

  String _getTipImage(DrawTipStatus status) {
    if (status == DrawTipStatus.wrong) {
      return R.assetsImagesDrawErrorTips;
    } else if (status == DrawTipStatus.correctButLocationWrong) {
      return R.assetsImagesCorrectWrongLocation;
    }
    return "";
  }

  double _getTipWidth(DrawTipStatus status) {
    if (status == DrawTipStatus.wrong) {
      return 163.w;
    } else if (status == DrawTipStatus.correctButLocationWrong) {
      return 215.w;
    }
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    return Selector<GameDrawTipModel, DrawTipStatus>(
      selector: (context, model) => model.drawTipStatus,
      builder: (context, drawTipStatus, child) => AnimatedSwitcher(
        duration: const Duration(milliseconds: 400),
        reverseDuration: const Duration(milliseconds: 200),
        switchInCurve: const ElasticOutCurve(0.6),
        switchOutCurve: Curves.ease,
        transitionBuilder: (child, anim) => ScaleTransition(
          scale: anim,
          child: child,
          alignment: Alignment(-0.7, 1.0),
        ),
        child: drawTipStatus != DrawTipStatus.noTip
            ? SafeArea(
                child: Container(
                  width: _getTipWidth(drawTipStatus),
                  height: 60.w,
                  alignment: Alignment(0, -0.2),
                  decoration: BoxDecoration(image: DecorationImage(image: AssetImage(_getTipImage(drawTipStatus)))),
                  child: Text(
                    _getTip(drawTipStatus),
                    style: TextStyle(
                        fontWeight: getFontWeight(context),
                        fontFamily: getFamilyName(context),
                        fontSize: 15.sp,
                        color: Colors.black),
                  ),
                ),
              )
            : SizedBox.shrink(),
      ),
    );
  }
}
