import 'package:bestBrain/config/screen_config.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/model/provider/game_model/game_scene_switch_model.dart';
import 'package:bestBrain/r.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class EraseSwitchTip extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final model = Provider.of<GameSceneSwitchModel>(context, listen: false);
    return Selector2<GameSceneSwitchModel, GameModel, bool>(
      selector: (_, model, gameModel) => model.showEraseTip && !gameModel.baseGame.isCorrect,
      builder: (_, isShow, child) => Visibility(
          visible: isShow,
          child: Container(
            height: 70.w,
            width: 308.w,
            margin: EdgeInsets.only(bottom: 15.0.w + bottomAdHeight + 100.w),
            alignment: Alignment.center,
            child: Stack(
              children: [
                Align(
                  alignment: Alignment.centerRight,
                  child: Container(
                    width: 274.w,
                    height: 34.w,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(image: DecorationImage(image: AssetImage(R.assetsImagesGameSwitchEraseTipBg))),
                    child: Text(
                      model.status == SwitchSceneStatus.eraseToDraw ? S.of(context).drawTheAnswer : S.of(context).eraseTheAnswer,
                      style: TextStyle(fontSize: 14.sp, color: Colors.black, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Image.asset(model.status == SwitchSceneStatus.eraseToDraw ? R.assetsImagesGameSwitchScenePen : R.assetsImagesGameSwitchEraseTip, width: 70.w, height: 70.w),
                )
              ],
            ),
          )),
    );
  }
}
