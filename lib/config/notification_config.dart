import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/model/provider/remote_config_model.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/notification/base_notification.dart';
import 'package:bestBrain/notification/egg_split_notification/egg_split_notification.dart';
import 'package:bestBrain/notification/normal_notification/normal_notification.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/adjust_helper.dart';
import 'package:bestBrain/utils/feedback_util.dart';
import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';

class NotificationConfig {
  factory NotificationConfig() => _getInstance();

  static NotificationConfig get instance => _getInstance();

  static NotificationConfig _instance;

  static NotificationConfig _getInstance() {
    if (_instance == null) {
      _instance = NotificationConfig._internal();
    }
    return _instance;
  }

  NotificationConfig._internal();

  void showEggSplit1(BuildContext context) {
    showEggSplitNotification(context, umengKey: 'egg_split1', image: R.assetsImagesIcNotificationEggSplit1, level: 15);
  }

  void showEggSplit2(BuildContext context) {
    showEggSplitNotification(context, umengKey: 'egg_split2', image: R.assetsImagesIcNotificationEggSplit2, level: 10);
  }

  void showEggSplit3(BuildContext context) {
    showEggSplitNotification(context, umengKey: 'egg_split3', image: R.assetsImagesIcNotificationEggSplit3, level: 5);
  }

  void showPet(BuildContext context) {
    showNormalNotification(context, umengKey: 'pet', image: R.assetsImagesIcNotificationPet, text: S.of(context).notification_pets, onTapNotification: (ctx) => PageConfig.instance.popToHomePetEdit(ctx));
  }

  void showPetHelp(BuildContext context, {@required int level}) {
    var image;

    if (level < petLevelSplit1) {
      image = R.assetsImagesIcNotificationEggSplit1;
    } else if (level < petLevelSplit2) {
      image = R.assetsImagesIcNotificationEggSplit2;
    } else if (level < petLevelSplit3) {
      image = R.assetsImagesIcNotificationEggSplit3;
    } else {
      return;
    }

    showNormalNotification(context, umengKey: 'pet_help', umengMap: {'level': '$level'}, image: image, text: S.of(context).iCanHelpYouAfterBirth, onTapNotification: (ctx) => PageConfig.instance.popToHomePetEditEggRotate(ctx));
  }

  Future<bool> showTutorial(BuildContext context, GameModel model)async {
    if (model.gameMode == normalMode) {
      return await NotificationConfig.instance._showTutorialNotification(context, model, level: model.customsPass + 1);
    }
    return false;
  }

  Future<bool> _showTutorialNotification(BuildContext context, GameModel model, {@required int level}) async {
    String image;
    String text;
    String umengKey;
    OnTapNotification onTap;
    String spKey;
    var remoteModel = model.remoteConfigModel;

    bool isShow = false;

    if (level >= int.tryParse(remoteModel.tutorialBall[0]) && remoteModel.tutorialBall[1] == "true" && !await AdjustHelper.onlyOnceSp(SharedPreferencesKeys.showTutorialBall)) {
      image = R.assetsImagesTutorialBall;
      text = S.of(context).new_mode_challenge;
      umengKey = "tutorial_ball";
      onTap = (ctx) {
        FeedbackUtil.click();
        PageConfig.instance.popToHome(ctx);
        PageConfig.instance.startHomeBallPage(ctx);
      };
      spKey = SharedPreferencesKeys.showTutorialBall;
    }
    if (level >= int.tryParse(remoteModel.tutorialFeature[0]) && remoteModel.tutorialFeature[1] == "true" && !await AdjustHelper.onlyOnceSp(SharedPreferencesKeys.showTutorialFeature)) {
      image = R.assetsImagesTutorialFeature;
      text = S.of(context).new_mode_challenge;
      umengKey = "tutorial_feature";
      onTap = (ctx) {
        FeedbackUtil.click();
        PageConfig.instance.popToHome(ctx);
        PageConfig.instance.startHomeDetectivePage(ctx);
      };
      spKey = SharedPreferencesKeys.showTutorialFeature;
    }
    if (level >= int.tryParse(remoteModel.tutorialStory[0]) && remoteModel.tutorialStory[1] == "true" && !await AdjustHelper.onlyOnceSp(SharedPreferencesKeys.showTutorialStory)) {
      image = R.assetsImagesTutorialStory;
      text = S.of(context).new_mode_challenge;
      umengKey = "tutorial_story";
      onTap = (ctx) {
        FeedbackUtil.click();
        PageConfig.instance.popToHome(ctx);
        PageConfig.instance.startMainLineListPage(ctx, initPage: 1);
      };
      spKey = SharedPreferencesKeys.showTutorialStory;
    }

    if(spKey != null){
      isShow = true;
      AdjustHelper.setOnlyOnceSp(spKey);
      showNormalNotification(model.context, umengKey: umengKey, image: image, text: text, onTapNotification: onTap);
    }

    return isShow;
  }
}
