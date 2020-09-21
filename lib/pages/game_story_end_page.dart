import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/provider/game_story_end_model.dart';
import 'package:bestBrain/pages/game_page/game_material_view_widget.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:bestBrain/widgets/clipper_shape_border.dart';
import 'package:bestBrain/widgets/stroke_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

const String _clipPathBg =
    "M42.82,0H214.18c24.51,0,62.61,3.49,91.73,3.49C378.26,3.49,448.41,0,507.05,0h83.41c24.71-3.47,34.93,16.41,34.93,36.65,0,0,.53,59.44-3.92,103.62-5.48,67.52,6.14,139.58,3.92,172.63.42,63.68-7,132.57.51,202.37,0,37.31-.71,118.38-1.65,210.66-.39,37.61,2.09,88.32,1.65,127.86-.39,35.21-3.68,59.28-4.06,92.78-.46,40,4.45,82.88,4.06,115.51-.23,19.41-2.51,36.47-2.73,51.07-.48,33.66,1.19,52.69,1.19,52.69,0,20.24-20.77,36.65-40.07,36.65,0,0-97.72,7-211.56-3.11-99.36-6.54-190.54-.57-218.15,3.11-58.87,7.84-117.92,0-117.92,0-19.3,0-34.94-16.41-34.94-36.65,0,0,.06-54.62.34-133.41.12-33.28-2.6-69.72-2.39-109.2.11-21.63,3.11-45,3.25-67.64.23-35-1.56-70.63-1.23-105.7.11-12.63,2.3-25.48,2.43-38.12,1-93.64,2.39-175.71,4.35-214.52C16,459.88,8.76,217,7.89,197.06c-1.66-37.88,4.75-66,4.75-94.25S7.89,36.65,7.89,36.65C7.89,16.41,23.53,0,42.82,0Z";

class GameStoryEndPage extends StatelessWidget {
  final int storyIndex;

  GameStoryEndPage(this.storyIndex);

  @override
  Widget build(BuildContext context) {
    Provider.of<GameStoryEndModel>(context, listen: false).storyIndex = storyIndex;

    return WillPopScope(
      onWillPop: ()async{
        return false;
      },
      child: Scaffold(
        body: Stack(
          children: <Widget>[
            Align(
              alignment: Alignment.topCenter,
              child: AspectRatio(
                  aspectRatio: 360 / 430, child: MaterialView(gameStoryList[storyIndex].profileList.last, true)),
            ),
            Align(
                alignment: Alignment(0.0, 0.5),
                child: Selector<GameStoryEndModel, bool>(
                  selector: (context, model) => model.isEvaluation,
                  builder: (context, isEvaluation, child) => AnimatedSwitcher(
                      duration: Duration(milliseconds: 350),
                      transitionBuilder: (child, animation) => ScaleTransition(
                            scale: animation,
                            child: child,
                            alignment: Alignment.center,
                          ),
                      child: isEvaluation || gameStoryList[storyIndex].isStoryOver
                          ? _StoryEndPage2(
                              key: ValueKey("$isEvaluation"),
                            )
                          : _StoryEndPage1(
                              key: ValueKey("$isEvaluation"),
                            )),
                ))
          ],
        ),
      ),
    );
  }
}

class _StoryEndPage1 extends StatelessWidget {
  final Key key;

  _StoryEndPage1({this.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      key: key,
      constraints: BoxConstraints(maxWidth: 306 * 1.1, maxHeight: 335 * 1.1),
      child: AspectRatio(
        aspectRatio: 306 / 335,
        child: Material(
          color: Colors.white,
          shape: ClipperShapeBorder(_clipPathBg, Size(626, 1206), borderWidth: 2),
          child: Column(
            children: <Widget>[
              SizedBox(height: 19),
              Text(
                S.of(context).toBeContinued,
                style: TextStyle(color: Colors.black, fontSize: 21,fontWeight: getFontWeight(context),fontFamily: getFamilyName(context)),
              ),
              SizedBox(height: 8),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 22),
                child: Text(
                  S.of(context).doYouLikeStoriesLikeThisWeNeedToDo,
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.black, fontSize: 16,fontWeight: getFontWeight(context),fontFamily: getFamilyName(context)),
                ),
              ),
              SizedBox(height: 21),
              Expanded(
                flex: 1,
                child: StoryGameItem(
                  text: S.of(context).veryNecessary,
                  imageBg: R.assetsImagesStoryEndSelectBg,
                  onNext: () {
                    Provider.of<GameStoryEndModel>(context, listen: false).haveEvaluation(context,"very necessary");
                  },
                ),
              ),
              Expanded(
                  flex: 1,
                  child: StoryGameItem(
                    imageBg: R.assetsImagesStoryEndSelectBg,
                    text: S.of(context).need,
                    onNext: (){
                      Provider.of<GameStoryEndModel>(context, listen: false).haveEvaluation(context,"need");
                    },
                  )),
              Expanded(
                  flex: 1,
                  child: StoryGameItem(
                    imageBg: R.assetsImagesStoryEndSelectBg,
                    text: S.of(context).neither,
                    onNext: (){
                      Provider.of<GameStoryEndModel>(context, listen: false).haveEvaluation(context,"Neither");
                    },
                  )),
              SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }
}

class _StoryEndPage2 extends StatelessWidget {
  final Key key;

  _StoryEndPage2({this.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      constraints: BoxConstraints(maxWidth: 306 * 1.1, maxHeight: 335 * 1.1),
      child: AspectRatio(
        aspectRatio: 306 / 252,
        child: Material(
          color: Colors.white,
          shape: ClipperShapeBorder(_clipPathBg, Size(626, 1206), borderWidth: 2),
          child: Column(
            children: <Widget>[
              SizedBox(height: 27),
              Text(
                S.of(context).toBeContinued,
                style: TextStyle(color: Colors.black, fontSize: 21,fontWeight: getFontWeight(context),fontFamily: getFamilyName(context)),
              ),
              SizedBox(height: 8),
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
              SizedBox(height: 22),
            ],
          ),
        ),
      ),
    );
  }
}

class StoryGameItem extends StatelessWidget {
  final String imageBg;
  final VoidCallback onNext;
  final String text;

  StoryGameItem({this.imageBg, this.onNext, this.text});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () {
        onNext();
      },
      child: Container(
        width: 260,
        height: 55,
        alignment: Alignment.center,
        decoration: BoxDecoration(image: DecorationImage(image: AssetImage(imageBg))),
        child: StrokeTextWidget(
          text: text,
          fontSize: 22,
          fontFamily: getFamilyName(context),
          fontWeight: getFontWeight(context),
        ),
      ),
    );
  }
}
