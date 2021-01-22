import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/dialog/pet_challenge_dialog.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/db/provider/story_db_provider.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/model/provider/home_model.dart';
import 'package:bestBrain/model/provider/home_pet_model.dart';
import 'package:bestBrain/model/provider/home_scene_model.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/model/provider/pet_rewarded_level_model.dart';
import 'package:bestBrain/model/provider/player_model.dart';
import 'package:bestBrain/model/provider/remote_config_model.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/pages/home_page/child/home_pet_page/child/home_pet_change_anim.dart';
import 'package:bestBrain/pages/home_page/child/home_pet_page/child/mark_tag.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/feedback_util.dart';
import 'package:bestBrain/utils/shadow_image_widget.dart';
import 'package:bestBrain/utils/story_helper.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:bestBrain/widgets/ad_show_point_mixin.dart';
import 'package:bestBrain/widgets/click_scale_widget.dart';
import 'package:bestBrain/widgets/transition_anim.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/size_extension.dart';
import 'package:tuple/tuple.dart';
import 'package:supercharged/supercharged.dart';

class HomePetTop extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100.w + MediaQuery.of(context).padding.top,
      child: Stack(
        children: <Widget>[
          Align(
            alignment: Alignment.topLeft,
            child: HomePetSlideAnim(
              tween: Tween<Offset>(begin: Offset.zero, end: Offset(-1, 0)),
              child: Container(
                margin: EdgeInsets.only(top: MediaQuery.of(context).padding.top + 6.w, left: 10.5.w),
                child: _Settings(),
              ),
            ),
          ),
          Positioned(
            top: 0,
            right: 9.5.w,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                HomePetSlideAnim(
                  tween: Tween<Offset>(begin: Offset.zero, end: Offset(0, -1)),
                  child: Container(
                    margin: EdgeInsets.only(top: MediaQuery.of(context).padding.top + 9.5.w),
                    child: Light(),
                  ),
                ),
                SizedBox(width: 7.5.w),
                Container(
                  margin: EdgeInsets.only(top: MediaQuery.of(context).padding.top + 9.5.w),
                  child: Coin(),
                ),
              ],
            ),
          ),
          Positioned(
            right: 0,
            top: 57.w + MediaQuery.of(context).padding.top,
            child: HomePetSlideAnim(
              tween: Tween<Offset>(begin: Offset.zero, end: Offset(1, 0)),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  // _PetTask(),
                  // SizedBox(width: 11.5.w),
                  _Pen(),
                  SizedBox(width: 11.5.w),
                  _Christmas(),
                  _PetChallenge(),
                  _SignIn(),
                  SizedBox(width: 11.5.w),
                  _Store(),
                  SizedBox(width: 13.5.w),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Settings extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return AdShowPointWidget(
      adType: '插屏',
      adPosition: '内容_首页设置',
      child: ClickScaleWidget(
        onTap: () => Provider.of<HomeModel>(context, listen: false).logic.onSettings(),
        scale: 0.9,
        width: 44.w,
        height: 44.w,
        child: Image.asset(R.assetsImagesHomeSetting),
      ),
    );
  }
}

class _Pen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ClickScaleWidget(
      onTap: () => Provider.of<HomeModel>(context, listen: false).logic.onPen(),
      scale: 0.9,
      width: 38.w,
      height: 37.w,
      child: ShadowImage(
        image: R.assetsImagesHomeTopBarPen,
      ),
    );
  }
}

class _SignIn extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ClickScaleWidget(
      onTap: () => Provider.of<HomeModel>(context, listen: false).logic.onSignIn(),
      scale: 0.9,
      width: 38.w,
      height: 37.w,
      child: ShadowImage(
        image: R.assetsImagesHomeTopBarSignin,
      ),
    );
  }
}

class _PetTask extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<PetModel, bool>(
      selector: (_, model) => model.isComplete == true,
      builder: (_, isComplete, child) => ClickScaleWidget(
        onTap: () {
          if (isComplete) {
            FeedbackUtil.click();
            Provider.of<HomeModel>(context, listen: false).logic.onPetTask();
          }
        },
        scale: 0.9,
        width: 38.w,
        height: 37.w,
        child: ShadowImage(
          image: isComplete ? R.assetsImagesHomePetTask : R.assetsImagesPetTaskHomeLock,
        ),
      ),
    );
  }
}


class _Christmas extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<RemoteConfigModel, bool>(
      builder: (_, isShow, child) => Visibility(
        visible: isShow,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            ClickScaleWidget(
              onTap: () async {
                var provider = StoryDbProvider();
                var storyList = await provider.queryStoryList();

                var selectLevel = gameStoryList.indexWhere((element) => element.title == christmasName);
                var storyBean = gameStoryList[selectLevel];

                var firstWhere = storyList?.firstWhere((element) => element.title == storyBean.title,
                    orElse: () => null);

                if (firstWhere == null || firstWhere.schedule == 0) {
                  var text = await TranslationHelper.translationTitle(context, storyBean.startTitle);
                  showTransitionAnim(context, [text], () {
                    PageConfig.instance.startGamePage(context, selectLevel: selectLevel, gameMode: storyMode);
                  });
                } else if (firstWhere.schedule >= storyBean.profileList.length) {
                  //表示当前已完成所有关卡
                  if (storyBean.isStoryOver) {
                    if (storyBean.endImages == null) {
                      PageConfig.instance.startStoryEndPage(context, selectLevel, page: 2, replace: false);
                    } else {
                      //故事已完结,判断是否看过结尾
                      final isFinish = await StoryHelper.isFinishAllStory(storyBean.title);
                      if (isFinish) {
                        PageConfig.instance.startStoryEndPage(context, selectLevel, page: 4, replace: false);
                      } else {
                        PageConfig.instance.startStoryEndPage(context, selectLevel, page: 3, replace: false);
                      }
                    }
                  } else {
                    //故事未完结，有续集
                    PageConfig.instance.startStoryEndPage(context, selectLevel, page: 2, replace: false);
                  }
                } else {
                  PageConfig.instance.startGamePage(context, selectLevel: selectLevel, gameMode: storyMode);
                }
              },
              scale: 0.9,
              width: 38.w,
              height: 37.w,
              child: ShadowImage(image: R.assetsImagesIcHomeChristmas),
            ),
            SizedBox(width: 11.5.w),
          ],
        ),
      ),
      selector: (_, model) => model.showChristmasEntrance,
    );
  }
}

class _PetChallenge extends StatefulWidget {
  @override
  __PetChallengeState createState() => __PetChallengeState();
}

class __PetChallengeState extends State<_PetChallenge> {

  bool _isClick = false;

  @override
  Widget build(BuildContext context) {
    final levelModel = Provider.of<PetRewardedLevelModel>(context, listen: false);

    return Selector3<PetRewardedLevelModel, PetModel, HomeSceneModel, Tuple4<bool, bool, int, int>>(
      builder: (_, tuple, child) =>tuple.item4 == 0 ?
          SizedBox.shrink() :
          Visibility(
            visible: tuple.item1,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Stack(
                  children: [
                    Visibility(
                      visible: tuple.item2 && levelModel.dbList.first.sceneLevel <= tuple.item3,
                      child: ClickScaleWidget(
                        onTap: () {
                          umengEvent(name: "click_home_pet_challenge");
                          showPetChallengeDialog(context);
                          setState(() {
                            _isClick = true;
                          });
                        },
                        scale: 0.9,
                        width: 38.w,
                        height: 37.w,
                        child: ShadowImage(
                          image: R.assetsImagesIcPetChallenge,
                        ),
                      ),
                    ),
                    Visibility(
                      visible: !tuple.item2 || levelModel.dbList.first.sceneLevel > tuple.item3,
                      child: ClickScaleWidget(
                        onTap: () {
                          if (tuple.item2) {
                            Provider.of<HomePetModel>(context, listen: false).logic.showPetChallengeAllLockTip();
                          }
                        },
                        scale: 0.9,
                        width: 38.w,
                        height: 37.w,
                        child: ShadowImage(
                          image: R.assetsImagesPetChallengeLock,
                        ),
                      ),
                    ),
                    Visibility(
                      visible: !_isClick && tuple.item2 && levelModel.dbList.first.sceneLevel <= tuple.item3,
                      child: Positioned(
                        top: 0,
                        right: 0,
                        child: Transform.translate(
                            offset: Offset(6.0.w, -6.w),
                            child: MarkTag(child: Image.asset(R.assetsImagesIcHomeChristmasTag, width: 20.w, height: 20.w))),
                      ),
                    ),
                  ],
                ),
                SizedBox(width: 11.5.w),
              ],
            ),
          ),
      selector: (_, model, petModel, sceneModel) => Tuple4(!model.isAllChallengePass, petModel.isComplete == true, sceneModel.scene.level, model.dbList.length),
    );
  }
}

class _Store extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ClickScaleWidget(
      onTap: () => Provider.of<HomeModel>(context, listen: false).logic.onStore(),
      scale: 0.9,
      width: 38.w,
      height: 37.w,
      child: ShadowImage(
        image: R.assetsImagesHomeTopBarStore,
      ),
    );
  }
}

class Light extends StatelessWidget {
  final bool enable;

  Light({this.enable = true});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: !enable ? null : () => Provider.of<GlobalModel>(context, listen: false).logic.onLight(context),
      child: Container(
        width: 94.w,
        height: 40.w,
        padding: EdgeInsets.only(left: 28.w, right: 22.w, top: 1.w),
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage(R.assetsImagesIcLightBg)),
        ),
        alignment: Alignment(0, 0.1),
        child: Selector<PlayerModel, int>(
          builder: (_, light, child) => Text(
            '$light',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16.sp, fontFamily: 'baloob'),
            maxLines: 1,
          ),
          selector: (_, model) => model.light,
        ),
      ),
    );
  }
}

class LightNormal extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 87.5.w,
      height: 39.w,
      padding: EdgeInsets.only(left: 28.w, right: 7.w, top: 1.w),
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(R.assetsImagesIcLightNormalBg)),
      ),
      alignment: Alignment(0, 0.1),
      child: Selector<PlayerModel, int>(
        builder: (_, light, child) => Text(
          '$light',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 16.sp, fontFamily: 'baloob'),
          maxLines: 1,
        ),
        selector: (_, model) => model.light,
      ),
    );
  }
}

class Coin extends StatelessWidget {
  final bool enable;

  Coin({this.enable = true});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: !enable ? null : () => Provider.of<GlobalModel>(context, listen: false).logic.onCoin(context),
      child: Container(
        width: 94.w,
        height: 40.w,
        padding: EdgeInsets.only(left: 30.w, right: 20.w, top: 1.w),
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage(R.assetsImagesIcCoinBg)),
        ),
        alignment: Alignment(0, 0.1),
        child: Selector<PlayerModel, int>(
          builder: (_, coin, child) => Text(
            '$coin',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16.sp, fontFamily: 'baloob'),
            maxLines: 1,
          ),
          selector: (_, model) => model.coin,
        ),
      ),
    );
  }
}

class CoinNormal extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 87.5.w,
      height: 39.w,
      padding: EdgeInsets.only(left: 30.w, right: 5.w, top: 1.w),
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(R.assetsImagesIcCoinNormalBg)),
      ),
      alignment: Alignment(0, 0.1),
      child: Selector<PlayerModel, int>(
        builder: (_, coin, child) => Text(
          '$coin',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 16.sp, fontFamily: 'baloob'),
          maxLines: 1,
        ),
        selector: (_, model) => model.coin,
      ),
    );
  }
}

class NotAllLockTip extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector2<HomePetModel, PetRewardedLevelModel, Tuple2<bool, int>>(
      builder: (_, tuple, child) => AnimatedSwitcher(
        duration: 250.milliseconds,
        reverseDuration: 250.milliseconds,
        transitionBuilder: (child, animation) => ScaleTransition(
          scale: animation,
          alignment: Alignment(0.3, -1.0),
          child: child,
        ),
        child: tuple.item1 && tuple.item2 != 0
            ? Container(
                width: 173.w,
                height: 60.w,
                padding: EdgeInsets.symmetric(horizontal: 10.w),
                decoration: BoxDecoration(image: DecorationImage(image: AssetImage(R.assetsImagesPetChallengeTipBg))),
                alignment: Alignment(0.0, 0.2),
                child: Text(
                  S.of(context).pet_challenge_lock_tip('${Provider.of<PetRewardedLevelModel>(context, listen: false).dbList.first.sceneLevel}'),
                  style: TextStyle(fontSize: 13.sp, color: Colors.black, fontWeight: FontWeight.bold),
                ),
              )
            : SizedBox.shrink(),
      ),
      selector: (_, model, petLevelModel) => Tuple2(model.showAllLockPetChallengeTip, petLevelModel.dbList.length),
    );
  }
}
