import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/ad/ad_proxy.dart';
import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/game_story_end_model.dart';
import 'package:bestBrain/pages/game_page/game_material_view_widget.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:bestBrain/widgets/clipper_shape_border.dart';
import 'package:bestBrain/widgets/stroke_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:bestBrain/utils/tablet_size_extension.dart';

const String _clipPathBg =
    "M42.82,0H214.18c24.51,0,62.61,3.49,91.73,3.49C378.26,3.49,448.41,0,507.05,0h83.41c24.71-3.47,34.93,16.41,34.93,36.65,0,0,.53,59.44-3.92,103.62-5.48,67.52,6.14,139.58,3.92,172.63.42,63.68-7,132.57.51,202.37,0,37.31-.71,118.38-1.65,210.66-.39,37.61,2.09,88.32,1.65,127.86-.39,35.21-3.68,59.28-4.06,92.78-.46,40,4.45,82.88,4.06,115.51-.23,19.41-2.51,36.47-2.73,51.07-.48,33.66,1.19,52.69,1.19,52.69,0,20.24-20.77,36.65-40.07,36.65,0,0-97.72,7-211.56-3.11-99.36-6.54-190.54-.57-218.15,3.11-58.87,7.84-117.92,0-117.92,0-19.3,0-34.94-16.41-34.94-36.65,0,0,.06-54.62.34-133.41.12-33.28-2.6-69.72-2.39-109.2.11-21.63,3.11-45,3.25-67.64.23-35-1.56-70.63-1.23-105.7.11-12.63,2.3-25.48,2.43-38.12,1-93.64,2.39-175.71,4.35-214.52C16,459.88,8.76,217,7.89,197.06c-1.66-37.88,4.75-66,4.75-94.25S7.89,36.65,7.89,36.65C7.89,16.41,23.53,0,42.82,0Z";

class GameStoryEndPage extends StatefulWidget {
  final int storyIndex;

  final int page;

  GameStoryEndPage(this.storyIndex, this.page);

  @override
  _GameStoryEndPageState createState() => _GameStoryEndPageState();
}

class _GameStoryEndPageState extends State<GameStoryEndPage> {
  Widget _switchPage(int page) {
    var widget;
    switch (page) {
      case 1:
        /// 没有完结的剧情，打开这个
        ///
        /// 需要续集吗  （非常需要/需要/不需要）
        widget = _StoryEndPage1();
        break;
      case 2:
        /// 已完结，但是没有配置结局的图，打开这个
        ///
        /// 全部通过   （再玩一次/返回）
        widget = _StoryEndPage2();
        break;
      case 3:
        /// 已完结，有结局图，还没有看过，第一次看结局需要广告
        ///
        /// 全部通过   （广告看结局/返回）
        widget = _StoryEndPage3();
        break;
      case 4:
        /// 已完结，有结局图，重复看，就需要看广告了
        ///
        /// 全部通过   （玩/看结局）
        widget = _StoryEndPage4();
        break;
      default:
        widget = SizedBox.shrink();
    }
    return widget;
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      Provider.of<GameStoryEndModel>(context, listen: false).initPage(widget.page);
    });
  }

  @override
  Widget build(BuildContext context) {
    Provider.of<GameStoryEndModel>(context, listen: false).storyIndex = widget.storyIndex;

    return WillPopScope(
      onWillPop: () async {
        return false;
      },
      child: Scaffold(
        body: Stack(
          children: <Widget>[
            Align(
              alignment: Alignment.topCenter,
              child: AspectRatio(
                aspectRatio: 360 / 430,
                child: Selector<GameStoryEndModel, bool>(
                  builder: (_, isWatchEnd, child) => isWatchEnd ? Image.asset(gameStoryList[widget.storyIndex].endImages!.last) : MaterialView(gameStoryList[widget.storyIndex].profileList!.last, true),
                  selector: (_, model) => model.watchEnd,
                ),
              ),
            ),
            Align(
              alignment: Alignment(0.0, 0.5),
              child: Selector<GameStoryEndModel, int>(
                selector: (context, model) => model.page,
                builder: (context, page, child) => AnimatedSwitcher(
                  duration: Duration(milliseconds: 350),
                  transitionBuilder: (child, animation) => ScaleTransition(
                    scale: animation,
                    child: child,
                    alignment: Alignment.center,
                  ),
                  child: Container(key: ValueKey('$page'), child: _switchPage(page)),
                ),
              ),
            ),
            Positioned(left: 11.tws_1_5, top: 6.tws_1_5, child: _Back()),
          ],
        ),
      ),
    );
  }
}

class _StoryEndPage1 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      key: key,
      width: 306.tws_1_5,
      height: 335.tws_1_5,
      child: Material(
        color: Colors.white,
        shape: ClipperShapeBorder(_clipPathBg, Size(626, 1206), borderWidth: 2),
        child: Column(
          children: <Widget>[
            SizedBox(height: 19.tws_1_5),
            Text(
              S.of(context).toBeContinued,
              style: TextStyle(
                  color: Colors.black,
                  fontSize: 21.sp_1_5,
                  fontWeight: getFontWeight(context),
                  fontFamily: getFamilyName(context)),
            ),
            SizedBox(height: 12.tws_1_5),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 22.tws_1_5),
              child: Text(
                S.of(context).doYouLikeStoriesLikeThisWeNeedToDo,
                textAlign: TextAlign.center,
                style: TextStyle(
                    color: Colors.black,
                    fontSize: 16.sp_1_5,
                    fontWeight: getFontWeight(context),
                    fontFamily: getFamilyName(context)),
              ),
            ),
            SizedBox(height: 21.tws_1_5),
            StoryGameItem(
              text: S.of(context).veryNecessary,
              imageBg: R.assetsImagesStoryEndSelectBg,
              onNext: () {
                Provider.of<GameStoryEndModel>(context, listen: false).haveEvaluation(context, "very necessary");
              },
            ),
            SizedBox(height: 18.tws_1_5),
            StoryGameItem(
              imageBg: R.assetsImagesStoryEndSelectBg,
              text: S.of(context).need,
              onNext: () {
                Provider.of<GameStoryEndModel>(context, listen: false).haveEvaluation(context, "need");
              },
            ),
            SizedBox(height: 18.tws_1_5),
            StoryGameItem(
              imageBg: R.assetsImagesStoryEndSelectBg,
              text: S.of(context).neither,
              onNext: () {
                Provider.of<GameStoryEndModel>(context, listen: false).haveEvaluation(context, "Neither");
              },
            ),
            SizedBox(height: 12.tws_1_5),
          ],
        ),
      ),
    );
  }
}

class _StoryEndPage2 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      width: 306.tws_1_5,
      height: 335.tws_1_5,
      child: Container(
        width: 306.tws_1_5,
        height: 252.tws_1_5,
        child: Material(
          color: Colors.white,
          shape: ClipperShapeBorder(_clipPathBg, Size(626, 1206), borderWidth: 2),
          child: Column(
            children: <Widget>[
              SizedBox(height: 27.tws_1_5),
              Text(
                S.of(context).passAll,
                style: TextStyle(
                    color: Colors.black,
                    fontSize: 21.sp_1_5,
                    fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8.tws_1_5),
              Expanded(
                flex: 1,
                child: StoryGameItem(
                  text: S.of(context).playAgain,
                  imageBg: R.assetsImagesStoryEndSelectGreenBg,
                  onNext: () {
                    Provider.of<GameStoryEndModel>(context, listen: false).playAgain(context);
                  },
                ),
              ),
              Expanded(
                  flex: 1,
                  child: StoryGameItem(
                    text: S.of(context).reward_dialog_return,
                    imageBg: R.assetsImagesStoryEndSelectBg,
                    onNext: () {
                      Provider.of<GameStoryEndModel>(context, listen: false).popHome(context);
                    },
                  )),
              SizedBox(height: 22.tws_1_5),
            ],
          ),
        ),
      ),
    );
  }
}

class _StoryEndPage3 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 306.tws_1_5,
      height: 312.tws_1_5,
      child: Material(
        color: Colors.white,
        shape: ClipperShapeBorder(_clipPathBg, Size(626, 1206), borderWidth: 2),
        child: Column(
          children: <Widget>[
            SizedBox(height: 27.tws_1_5),
            Text(
              S.of(context).passAll,
              style: TextStyle(
                  color: Colors.black,
                  fontSize: 21.sp_1_5,
                  fontWeight: getFontWeight(context),
                  fontFamily: getFamilyName(context)),
            ),
            SizedBox(height: 8.tws_1_5),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 31.tws_1_5),
              child: Text(
                Provider.of<GameStoryEndModel>(context, listen: false).getSeeEndingText(context),
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16.sp_1_5, fontWeight: FontWeight.bold, color: Colors.black),
              ),
            ),
            SizedBox(height: 20.tws_1_5),
            Expanded(
                flex: 1,
                child: InkWell(
                  splashColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  onTap: () async {
                    ///观看结局
                    var bool = await showRewarded(context, '故事模式观看结局', gameMode: storyMode);
                    if (bool) {
                      Provider.of<GameStoryEndModel>(context, listen: false).seeEnding(context);
                    }
                  },
                  child: Container(
                    width: 260.tws_1_5,
                    height: 55.tws_1_5,
                    alignment: Alignment(0.3, -0.1),
                    decoration:
                        BoxDecoration(image: DecorationImage(image: AssetImage(R.assetsImagesStoryEndWatchVideo))),
                    child: StrokeTextWidget(
                      text: S.of(context).seeEnding,
                      fontSize: 22.sp_1_5,
                      fontFamily: '',
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                )),
            Expanded(
                flex: 1,
                child: StoryGameItem(
                  text: S.of(context).reward_dialog_return,
                  imageBg: R.assetsImagesStoryEndReturn,
                  onNext: () {
                    Provider.of<GameStoryEndModel>(context, listen: false).popHome(context);
                  },
                )),
            SizedBox(height: 22.tws_1_5),
          ],
        ),
      ),
    );
  }
}

class _StoryEndPage4 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 306.tws_1_5,
      height: 312.tws_1_5,
      child: Material(
        color: Colors.white,
        shape: ClipperShapeBorder(_clipPathBg, Size(626, 1206), borderWidth: 2),
        child: Column(
          children: <Widget>[
            SizedBox(height: 27.tws_1_5),
            Text(
              S.of(context).passAll,
              style: TextStyle(
                  color: Colors.black,
                  fontSize: 21.sp_1_5,
                  fontWeight: getFontWeight(context),
                  fontFamily: getFamilyName(context)),
            ),
            SizedBox(height: 8.tws_1_5),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 31.tws_1_5),
              child: Text(
                Provider.of<GameStoryEndModel>(context, listen: false).getSeeEndingText(context),
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16.sp_1_5, fontWeight: FontWeight.bold, color: Colors.black),
              ),
            ),
            SizedBox(height: 20.tws_1_5),
            Expanded(
              flex: 1,
              child: StoryGameItem(
                text: S.of(context).play,
                imageBg: R.assetsImagesStoryEndSelectGreenBg,
                onNext: () {
                  Provider.of<GameStoryEndModel>(context, listen: false).playAgain(context);
                },
              ),
            ),
            Expanded(
                flex: 1,
                child: StoryGameItem(
                  text: S.of(context).seeEnding,
                  imageBg: R.assetsImagesStoryEndSelectBg,
                  onNext: () {
                    Provider.of<GameStoryEndModel>(context, listen: false).seeEnding(context);
                  },
                )),
            SizedBox(height: 22.tws_1_5),
          ],
        ),
      ),
    );
  }
}

class StoryGameItem extends StatelessWidget {
  final String? imageBg;
  final VoidCallback? onNext;
  final String? text;

  StoryGameItem({this.imageBg, this.onNext, this.text});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () {
        onNext!();
      },
      child: Container(
        width: 260.tws_1_5,
        height: 55.tws_1_5,
        alignment: Alignment.center,
        decoration: BoxDecoration(image: DecorationImage(image: AssetImage(imageBg!))),
        child: StrokeTextWidget(
          text: text,
          fontSize: 22.sp_1_5,
          fontFamily: '',
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }
}

class _Back extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Selector<GameStoryEndModel, int>(
        builder: (_, page, child) => Visibility(visible: page == 4, child: child!),
        child: InkWell(
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
          onTap: () {
            Provider.of<GameStoryEndModel>(context, listen: false).popHome(context);
          },
          child: Image.asset(
            R.assetsImagesStoreBack,
            width: 43.tws_1_5,
          ),
        ),
        selector: (_, model) => model.page,
      ),
    );
  }
}
