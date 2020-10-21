import 'package:bestBrain/model/provider/game_model/game_timing_mode_model.dart';
import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/r.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'game_level_title_widget.dart';

class GameFollowTopBarWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        width: 103,
        height: 45,
        alignment: Alignment.centerRight,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Align(
              alignment: Alignment(0.0, 0.6),
              child: Selector<GlobalModel, bool>(
                selector: (context, model) => model.isShowCartoon,
                builder: (context, isShowCartoon, child) => isShowCartoon ? AreaIcon() : SizedBox.shrink(),
              ),
            ),
            SizedBox(width: 9),
            _GameTimingTime(),
          ],
        ),
      ),
    );
  }
}

class _GameTimingTime extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Consumer<GameTimingModeModel>(
      builder: (context, model, child) => Visibility(
        visible: model.showTiming,
        child: Container(
          margin: EdgeInsets.only(left: 7, right: 5),
          width: 42,
          height: 45,
          alignment: Alignment(0.0, 0.2),
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(
                  (model.countTimer - 1) == 0 ? R.assetsImagesGameTimingModeEndBg : R.assetsImagesGameTimingModeBg),
            ),
          ),
          child: Text(
            "${model.countTimer - 1}",
            style: TextStyle(fontSize: 15, color: Colors.black, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}
