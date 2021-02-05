import 'dart:ui';

import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/dialog/show_scale_rebound_dialog.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/db/provider/story_db_provider.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:bestBrain/widgets/stroke_text_widget.dart';
import 'package:bestBrain/widgets/transition_anim.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_screenutil/size_extension.dart';

import '../r.dart';

Future showChristmasGuideDialog(BuildContext context) async {
  // WillPopScope  ;  onWillPop: () async => false  ; 禁止返回键关闭dialog
  return await showScaleReboundDialog(
    routeName: "dialog_christmas_guide",
    context: context,
    builder: (context) => WillPopScope(
      child: _ChristmasGuideDialog(),
      onWillPop: () async => false,
    ),
  );
}

class _ChristmasGuideDialog extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 306.w,
              height: 348.w,
              child: Stack(
                children: [
                  Positioned.fill(child: Image.asset(R.assetsImagesChristmasGuideDialogBg)),
                  Positioned(
                    right: 5.w,
                    top: 7.w,
                    child: InkWell(
                      splashColor: Colors.transparent,
                      highlightColor: Colors.transparent,
                      onTap: () {
                        umengEvent(name: 'click_christmas_guide_close');
                        Navigator.of(context).pop();
                      },
                      child: Padding(
                        padding: EdgeInsets.all(13.w),
                        child: Image.asset(R.assetsImagesIcClose, width: 17.w, height: 17.w),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 50.w,
                    right: 50.w,
                    bottom: 29.w,
                    child: Text(
                      S.of(context).theChildWantsToSetOffFirecrackersAndHelpHer,
                      textAlign: TextAlign.center,
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16.sp, color: Colors.black),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 15.w),
            InkWell(
              splashColor: Colors.transparent,
              highlightColor: Colors.transparent,
              onTap: () async {
                var provider = StoryDbProvider();
                var storyList = await provider.queryStoryList();
                var selectLevel = gameStoryList.indexWhere((element) => element.title == springName);

                var firstWhere = storyList?.firstWhere((element) => element.title == gameStoryList[selectLevel].title,
                    orElse: () => null);

                if (firstWhere == null || firstWhere.schedule == 0) {
                  var text = await TranslationHelper.translationTitle(context, gameStoryList[selectLevel].startTitle);
                  showTransitionAnim(context, [text], () {
                    PageConfig.instance.startGamePage(context, selectLevel: selectLevel, gameMode: storyMode);
                  });
                } else {
                  PageConfig.instance.startGamePage(context, selectLevel: selectLevel, gameMode: storyMode);
                }
              },
              child: Container(
                width: 236.w,
                height: 62.w,
                alignment: Alignment.center,
                decoration:
                    BoxDecoration(image: DecorationImage(image: AssetImage(R.assetsImagesChristmasGuideGoNowBg))),
                child: StrokeTextWidget(
                  text: S.of(context).ratingGoNow,
                  fontSize: 22.sp,
                  fontWeight: FontWeight.w900,
                  fontFamily: '',
                  strokeWidth: 3.w,
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
