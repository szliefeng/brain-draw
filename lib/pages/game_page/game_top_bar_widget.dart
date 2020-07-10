import 'package:bestBrain/dialog/store_dialog.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/ad/ad_proxy.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/music_play_util.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:bestBrain/widgets/click_scale_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class GameTopBarWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 66,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: ClickScaleWidget(
              onTap: () async {
                umengEvent(name: "game_back");
                MusicPlayUtil.playButtonMusic(context);
                await showInterstitialFuture(context);
                Provider.of<GameModel>(context, listen: false).failLevelDotEvent();
                Navigator.of(context).pop();
              },
              scale: 0.9,
              width: 52,
              height: 52,
              child: Padding(
                padding: EdgeInsets.all(10),
                child: Image.asset(R.assetsImagesGameBack),
              ),
            ),
          ),
          Align(
            alignment: Alignment.center,
            child: Selector<GameModel, int>(
              selector: (context, model) => model.customsPass,
              builder: (context, pass, child) => Text(
                S.of(context).game_level(pass + 1),
                textAlign: TextAlign.end,
                style: TextStyle(fontSize: 30, color: Color(0xff2b2b2b), fontFamily: getFamilyName(context)),
              ),
            ),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: StoreNumWidget(isClick: true),
          ),
        ],
      ),
    );
  }
}

class StoreNumWidget extends StatelessWidget {
  final bool isClick;

  StoreNumWidget({this.isClick = false});

  @override
  Widget build(BuildContext context) {
    return Selector<GlobalModel, int>(
        selector: (context, model) => model.tipCount,
        builder: (context, count, child) => InkWell(
              splashColor: Colors.transparent,
              highlightColor: Colors.transparent,
              onTap: () {
                if (isClick) {
                  umengEvent(name: "game_click_store");
                  MusicPlayUtil.playButtonMusic(context);
                  showStoreDialog(context);
                }
              },
              child: Padding(
                padding: EdgeInsets.all(15),
                child: Container(
                  width: 72,
                  height: 36,
                  child: Stack(
                    children: [
                      Positioned(
                        right: 0,
                        top: 5,
                        child: Container(
                          width: 56,
                          height: 26,
                          alignment: Alignment(0.2, 0.0),
                          decoration: BoxDecoration(color: Colors.white, border: Border.all(color: Colors.black, width: 1), borderRadius: BorderRadius.only(topRight: Radius.circular(24), bottomRight: Radius.circular(24))),
                          child: Text(
                            "$count",
                            style: TextStyle(fontSize: 18, fontFamily: getFamilyName(context)),
                          ),
                        ),
                      ),
                      Image.asset(R.assetsImagesStoreLightBulb, width: 36, height: 36),
                    ],
                  ),
                ),
              ),
            ));
  }
}
