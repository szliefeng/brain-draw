// import 'package:bestBrain/config/page_config.dart';
// import 'package:bestBrain/model/bean/game_profile_bean.dart';
// import 'package:bestBrain/model/provider/game_model/base_game.dart';
// import 'package:bestBrain/model/provider/game_model/erase_draw_impl.dart';
// import 'package:bestBrain/model/provider/game_model/game_config.dart';
// import 'package:bestBrain/model/provider/game_model/game_timing_mode_model.dart';
// import 'package:bestBrain/model/provider/game_model/normal_draw_impl.dart';
// import 'package:bestBrain/model/provider/lock_mode_model.dart';
// import 'package:bestBrain/model/provider/pet_model.dart';
// import 'package:bestBrain/model/provider/pet_rewarded_level_model.dart';
// import 'package:bestBrain/model/sp/shared_preferences.dart';
// import 'package:bestBrain/utils/random_level_list.dart';
// import 'package:bestBrain/utils/special_buried_point_utils.dart';
// import 'package:bestBrain/utils/story_helper.dart';
// import 'package:bestBrain/utils/translation_helper.dart';
// import 'package:bestBrain/widgets/transition_anim.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
//
// class MultiModeDrawImpl extends BaseGame {
//
//   PetModel petModel;
//
//   LockModeModel lockModeModel;
//
//   PetRewardedLevelModel petRewardedLevelModel;
//
//   GameTimingModeModel gameTimingModeModel;
//
//   int schedule = 0;
//
//   GameMultiModeBean gameMultiBean;
//
//   NormalDrawImpl normalDrawImpl;
//
//   EraseDrawImpl eraseDrawImpl;
//
//   @override
//   void initContext(BuildContext context) {
//     super.initContext(context);
//     this.petModel = Provider.of<PetModel>(context, listen: false);
//     this.lockModeModel = Provider.of<LockModeModel>(context, listen: false);
//     this.petRewardedLevelModel = Provider.of<PetRewardedLevelModel>(context, listen: false);
//   }
//
//   @override
//   void loadGameResources() async {
//     final gameBean = RandomLevelList.getInstance().getGameBean(level);
//
//     if (gameBean is GameProfileBean) {
//       model.switchBaseGame(normalMode, level);
//       return;
//     } else if (gameBean is EraseBean) {
//       model.switchBaseGame(eraseMode, level);
//       return;
//     }
//
//     gameMultiBean = gameBean;
//     gameLevelTitleModel.resetHideLevelTitle();
//     baseBean = gameMultiBean.list[schedule];
//
//     umentTag = baseBean.umentTag;
//     if (baseBean is GameProfileBean) {
//       hintCount = hintCountConfig;
//     } else if (baseBean is EraseBean) {
//       hintCount = eraseTipCount;
//     }
//     isNewLevel = true;
//
//     super.loadGameResources();
//     BuriedPointUtils.instance.gtStartPlay(gameMode, isContinue, level);
//   }
//
//   @override
//   void answerCorrect() async {
//     paintBoardModel.lock = true;
//     hintCount = hintCountConfig;
//     gameStatus = GameStatus.correct;
//
//     clearPaintBoard();
//     gameLevelTitleModel.clearLevelTitle();
//
//     //保存最大值 判断是否是新关卡需要
//     await _saveMaximum();
//
//     Future.delayed(Duration.zero, () async {
//       storySchedule++;
//       await storyProvider.addMaterial(gameStory.title, storySchedule, hintCountConfig);
//       model.refresh();
//
//       BuriedPointUtils.instance.gtEndPlay("完成", gameMode, isContinue, level);
//     });
//   }
//
//   @override
//   void skipSuccess() async {
//     //保存最大值 判断是否是新关卡需要
//     await _saveMaximum();
//
//     storySchedule++;
//     await storyProvider.addMaterial(gameStory.title, storySchedule, hintCountConfig);
//
//     BuriedPointUtils.instance.gtEndPlay("完成", gameMode, isContinue, level);
//
//     nextLevel();
//   }
//
//   @override
//   void nextLevel() async {
//     super.nextLevel();
//     if (isAllPassCustoms) {
//       var gameEnd = await TranslationHelper.translationTitle(context, gameStory.endTitle);
//       showTransitionAnim(context, [gameEnd], () async {
//         if (gameStory.isStoryOver) {
//           //故事已完结,判断是否看过结尾
//           final isFinish = await StoryHelper.isFinishAllStory(gameStory.title);
//           if (isFinish) {
//             PageConfig.instance.startStoryEndPage(context, level, page: 4);
//           } else {
//             PageConfig.instance.startStoryEndPage(context, level, page: 3);
//           }
//         } else {
//           //故事未完结，有续集
//           PageConfig.instance.startStoryEndPage(context, level, page: 1, replace: true);
//         }
//       });
//       return;
//     }
//
//     hintCount = hintCountConfig;
//     clearPaintBoard();
//     paintBoardModel.lock = false;
//     gameStatus = GameStatus.normal;
//     loadGameResources();
//   }
//
//   @override
//   int get gameMode => storyMode;
//
//   @override
//   bool get isAllPassCustoms => storySchedule >= gameStory.profileList.length;
//
//   @override
//   void saveHintRecord(int hintRecord) {
//     storyProvider.addMaterial(gameStory.title, storySchedule, hintRecord);
//   }
//
//   Future _saveMaximum() async {
//     var sp = await SpUtil.instance;
//     var maximum = sp.getInt('maximum_${gameStory.title}') ?? 0;
//     //新关卡
//     if (storySchedule >= maximum) sp.putInt('maximum_${gameStory.title}', storySchedule + 1);
//   }
// }
