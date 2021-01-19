import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/pages/game_page/game_hint_change_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/size_extension.dart';

import 'package:bestBrain/model/provider/game_model/game_like_model.dart';
import 'package:bestBrain/r.dart';
import 'package:simple_animations/simple_animations.dart';
import 'package:supercharged/supercharged.dart';

class GameLikeWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector2<GameLikeModel, GameModel, bool>(
      builder: (_, isVisible, child) => Visibility(
        child: child,
        visible: isVisible,
      ),
      child: Padding(
        padding: EdgeInsets.only(right: 13.w),
        child: Container(
          width: 65.w,
          height: 102.w,
          child: Stack(
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _LikeButton(true),
                    SizedBox(height: 14.w),
                    _LikeButton(false),
                  ],
                ),
              ),
              Positioned(
                top: 0,
                right: 0,
                child: Transform.translate(
                  offset: Offset(0.0, -30.w),
                  child: _Tip(),
                ),
              ),
              Align(
                  alignment: Alignment.topLeft,
                  child: Transform.translate(
                    offset: Offset(-30.w, -40.w),
                    child: _GoodTip(),
                  )),
              Align(
                  alignment: Alignment.bottomLeft,
                  child: Transform.translate(
                    offset: Offset(-30.w, 40.w),
                    child: _BadTip(),
                  )),
            ],
          ),
        ),
      ),
      selector: (_, model, gameModel) => model.isVisible && gameModel.baseGame.isCorrect && gameModel.customsPass >= 7,
    );
  }
}

class _GoodTip extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<GameLikeModel, bool>(
      builder: (_, isShow, child) => AnimatedSwitcher(
        duration: 250.milliseconds,
        reverseDuration: 250.milliseconds,
        transitionBuilder: (child, animation) => ScaleTransition(
          scale: animation,
          alignment: Alignment(0.7, 1.0),
          child: child,
        ),
        child: isShow
            ? Container(
                width: 65.w,
                height: 42.w,
                decoration: BoxDecoration(image: DecorationImage(image: AssetImage(R.assetsImagesLikeGoodTipBg))),
                alignment: Alignment(0.0, -0.2),
          child: Text(
                  'Good?',
                  style: TextStyle(fontSize: 15.sp, color: Colors.black, fontWeight: FontWeight.bold),
                ),
              )
            : SizedBox.shrink(),
      ),
      selector: (_, model) => model.goodTip,
    );
  }
}

class _BadTip extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<GameLikeModel, bool>(
      builder: (_, isShow, child) => AnimatedSwitcher(
        duration: 250.milliseconds,
        reverseDuration: 250.milliseconds,
        transitionBuilder: (child, animation) => ScaleTransition(
          scale: animation,
          alignment: Alignment(0.7, -1.0),
          child: child,
        ),
        child: isShow
            ? Container(
                width: 65.w,
                height: 42.w,
                decoration: BoxDecoration(image: DecorationImage(image: AssetImage(R.assetsImagesLikeBadTipBg))),
                alignment: Alignment(0.0, 0.2),
                child: Text(
                  'Bad?',
                  style: TextStyle(fontSize: 15.sp, color: Colors.black, fontWeight: FontWeight.bold),
                ),
              )
            : SizedBox.shrink(),
      ),
      selector: (_, model) => model.badTip,
    );
  }
}

class _LikeButton extends StatelessWidget {
  const _LikeButton(this.isLike);

  ///是否是点赞
  final bool isLike;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () {
        final gameModel = Provider.of<GameModel>(context, listen: false);
        Provider.of<GameLikeModel>(context, listen: false).onLike(gameModel.umentTag, isLike, context);
      },
      child: Container(
        width: 44.w,
        height: 44.w,
        decoration: BoxDecoration(
            image: DecorationImage(image: AssetImage(isLike ? R.assetsImagesIcLike : R.assetsImagesIcDislike))),
      ),
    );
  }
}

class _Tip extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<GameLikeModel, bool>(
      builder: (_, isClick, child) => Visibility(
        visible: isClick,
        child: child,
      ),
      child: Container(
        height: 20.w,
        width: 40.w,
        child: GameHintChangeWidget(
          '+1',
          control: CustomAnimationControl.PLAY_FROM_START,
          speed: 0.6,
          onDismiss: () {
            Provider.of<GameLikeModel>(context, listen: false).onLikeInvisible();
          },
        ),
      ),
      selector: (_, model) => model.isClick,
    );
  }
}
