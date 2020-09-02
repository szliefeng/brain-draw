import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/music_play_util.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:bestBrain/widgets/click_scale_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tuple/tuple.dart';

class GameTopBarWidget extends StatelessWidget {
  final String isBackHome;

  GameTopBarWidget(this.isBackHome);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        height: 64,
        child: Stack(
          children: [
            Align(
              alignment: Alignment(-1.0,-0.1),
              child: ClickScaleWidget(
                onTap: () async {
                  Provider.of<GameModel>(context, listen: false).onTopBack(context, isBackHome);
                },
                scale: 0.9,
                width: 56,
                height: 56,
                child: Padding(
                  padding: EdgeInsets.all(14),
                  child: Image.asset(R.assetsImagesGameBack),
                ),
              ),
            ),
            Align(
              alignment: Alignment(0.0,-0.1),
              child: Selector<GameModel, Tuple2<int,int>>(
                selector: (context, model) => Tuple2(model.customsPass,model.gameMode),
                builder: (context, tuple2, child) => FutureBuilder(
                  future: tuple2.item2 == storyMode ?  TranslationHelper.translationTitle(context, gameStoryList[tuple2.item1].title) : null,
                  initialData: "",
                  builder: (context,builder) => Text(
                    tuple2.item2 == storyMode ? builder.hasData ? builder.data : "" : S.of(context).game_level(tuple2.item1 + 1),
                    style: TextStyle(
                        fontSize: 23,
                        color: Color(0xff2b2b2b),
                        fontWeight: getFontWeight(context),
                        fontFamily: getFamilyName(context)),
                  ),
                ),
              ),
            ),
            Align(
              alignment: Alignment(1.0,-0.1),
              child: StoreNumWidget(isClick: true),
            ),
          ],
        ),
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
        builder: (context, count, child) => GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () {
                if (isClick) {
                  umengEvent(name: "game_click_store");
                  MusicPlayUtil.playButtonMusic(context);
                  if (Provider.of<GameModel>(context, listen: false).normalLevelModel.isShowTutorial) {
                    return;
                  }
                  Provider.of<GlobalModel>(context, listen: false).isGameToStore = true;
                  PageConfig.instance.startStorePage(context);
                }
              },
              child: Padding(
                padding: EdgeInsets.only(right: 14),
                child: Container(
                  width: 45,
                  height: 44,
                  child: Stack(
                    children: [
                      Align(
                        alignment: Alignment.bottomLeft,
                        child: Image.asset(R.assetsImagesGameLightNumPic,width: 34,height: 37),
                      ),
                      Align(
                        alignment: Alignment.topRight,
                        child: Container(
                          width: 29,
                          height: 15,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage(R.assetsImagesGameLightNumBg)
                            )
                          ),
                          child: Text(
                            "$count",
                            textAlign: TextAlign.center,
                            softWrap: true,
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: Colors.black
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ));
  }
}
