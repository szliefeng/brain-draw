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
    showNormalNotification(
      context,
      umengKey: 'pet',
      image: R.assetsImagesIcNotificationPet,
      text: S.of(context).notification_pets,
      onTapNotification: (ctx) => PageConfig.instance.popToHomePetEdit(ctx),
    );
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

    showNormalNotification(
      context,
      umengKey: 'pet_help',
      umengMap: {'level': '$level'},
      image: image,
      text: S.of(context).iCanHelpYouAfterBirth,
      onTapNotification: (ctx) => PageConfig.instance.popToHomePetEditEggRotate(ctx),
    );
  }

  void showTutorialBall(BuildContext context) {
    showNormalNotification(
      context,
      umengKey: 'tutorial_ball',
      image: R.assetsImagesTutorialBall,
      text: S.of(context).new_mode_challenge,
      onTapNotification: (ctx) {
        PageConfig.instance.popToHome(ctx);
        PageConfig.instance.startHomeBallPage(ctx);
      },
    );
  }

  void showTutorialDetective(BuildContext context) {
    showNormalNotification(
      context,
      umengKey: 'tutorial_feature',
      image: R.assetsImagesTutorialFeature,
      text: S.of(context).new_mode_challenge,
      onTapNotification: (ctx) {
        PageConfig.instance.popToHome(ctx);
        PageConfig.instance.startHomeDetectivePage(ctx);
      },
    );
  }

  void showTutorialStory(BuildContext context) {
    showNormalNotification(
      context,
      umengKey: 'tutorial_story',
      image: R.assetsImagesTutorialStory,
      text: S.of(context).new_mode_challenge,
      onTapNotification: (ctx) {
        PageConfig.instance.popToHome(ctx);
        PageConfig.instance.startMainLineListPage(ctx, initPage: 1);
      },
    );
  }
}
