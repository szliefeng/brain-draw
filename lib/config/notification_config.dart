
import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/notification/egg_split_notification/egg_split_notification.dart';
import 'package:bestBrain/notification/normal_notification/normal_notification.dart';
import 'package:bestBrain/notification/unlock_mode_notification/unlock_mode_notification.dart';
import 'package:bestBrain/notification/unlock_remind_notification/unlock_remind_notification.dart';
import 'package:bestBrain/r.dart';
import 'package:flutter/cupertino.dart';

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
      onTapNotification: (ctx, index) => PageConfig.instance.popToHomePetEdit(ctx),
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
      onTapNotification: (ctx, index) => PageConfig.instance.popToHomePetEditEggRotate(ctx),
    );
  }

  void showTutorialBall(BuildContext context) {
    showNormalNotification(
      context,
      umengKey: 'tutorial_ball',
      image: R.assetsImagesTutorialBall,
      text: S.of(context).new_mode_challenge,
      onTapNotification: (ctx, index) {
        PageConfig.instance.popToHome(ctx);
        PageConfig.instance.popToHomeBall(ctx);
      },
    );
  }

  void showTutorialDetective(BuildContext context) {
    showNormalNotification(
      context,
      umengKey: 'tutorial_feature',
      image: R.assetsImagesTutorialFeature,
      text: S.of(context).new_mode_challenge,
      onTapNotification: (ctx, index) {
        PageConfig.instance.popToHome(ctx);
        PageConfig.instance.popToHomeDetective(ctx);
      },
    );
  }

  void showTutorialStory(BuildContext context) {
    showNormalNotification(
      context,
      umengKey: 'tutorial_story',
      image: R.assetsImagesTutorialStory,
      text: S.of(context).new_mode_challenge,
      onTapNotification: (ctx, index) {
        PageConfig.instance.popToHome(ctx);
        PageConfig.instance.popToHomeMainLineStory(ctx);
      },
    );
  }

  void showRemindRescuePrincess(BuildContext context) {
    showUnlockRemindNotification(
      context,
      umengKey: 'remind_rescue_princess',
      bgImage: R.assetsImagesIcNotificationRemindRescuePrincess,
      modeName: S.of(context).story_mode,
      name: S.of(context).rescue_princess,
    );
  }

  void showRemindHelpLitterSister(BuildContext context) {
    showUnlockRemindNotification(
      context,
      umengKey: 'remind_help_litter_sister',
      bgImage: R.assetsImagesIcNotificationRemindHelpLitterSister,
      modeName: S.of(context).story_mode,
      name: S.of(context).help_litter_sister,
    );
  }

  void showRemindPersonLife(BuildContext context) {
    showUnlockRemindNotification(
      context,
      umengKey: 'remind_person_life',
      bgImage: R.assetsImagesIcNotificationRemindPersonLife,
      modeName: S.of(context).story_mode,
      name: S.of(context).person_life,
    );
  }

  void showRemindEscapeFromTheCastle(BuildContext context) {
    showUnlockRemindNotification(
      context,
      umengKey: 'remind_escape_from_the_castle',
      bgImage: R.assetsImagesIcNotificationRemindEscapeFromTheCastle,
      modeName: S.of(context).story_mode,
      name: S.of(context).escape_from_the_castle,
    );
  }

  void showRemindDetective(BuildContext context) {
    showUnlockRemindNotification(
      context,
      umengKey: 'remind_detective',
      bgImage: R.assetsImagesIcNotificationRemindDetective,
      modeName: S.of(context).special_gameplay,
      name: S.of(context).detective,
    );
  }

  void showRemindBall(BuildContext context) {
    showUnlockRemindNotification(
      context,
      umengKey: 'remind_ball',
      bgImage: R.assetsImagesIcNotificationRemindBall,
      modeName: S.of(context).special_gameplay,
      name: S.of(context).ball,
    );
  }

  void showUnlockRescuePrincess(BuildContext context, {VoidCallback onNext}) {
    showUnlockModeNotification(
        context,
        umengKey: 'unlock_rescue_princess',
        bgImage: R.assetsImagesIcNotificationUnlockRescuePrincess,
        modeName: S.of(context).story_mode,
        name: S.of(context).rescue_princess,
        onTapNotification: (ctx, index){
          if (index == 0) {
            PageConfig.instance.popToHomeMainLineStory(context, index: 0);
          } else if(index == 1){
            onNext?.call();
          }
        }
    );
  }

  void showUnlockHelpLitterSister(BuildContext context,{VoidCallback onNext}) {
    showUnlockModeNotification(
        context,
        umengKey: 'unlock_help_litter_sister',
        bgImage: R.assetsImagesIcNotificationUnlockHelpLitterSister,
        modeName: S.of(context).story_mode,
        name: S.of(context).help_litter_sister,
        onTapNotification: (ctx, index){
          if (index == 0) {
            PageConfig.instance.popToHomeMainLineStory(context, index: 1);
          } else if(index == 1){
            onNext?.call();
          }
        }
    );
  }

  void showUnlockPersonLife(BuildContext context,{VoidCallback onNext}) {
    showUnlockModeNotification(
        context,
        umengKey: 'unlock_person_life',
        bgImage: R.assetsImagesIcNotificationUnlockPersonLife,
        modeName: S.of(context).story_mode,
        name: S.of(context).person_life,
        onTapNotification: (ctx, index){
          if (index == 0) {
            PageConfig.instance.popToHomeMainLineStory(context, index: 2);
          } else if(index == 1){
            onNext?.call();
          }
        }
    );
  }

  void showUnlockEscapeFromTheCastle(BuildContext context,{VoidCallback onNext}) {
    showUnlockModeNotification(
        context,
        umengKey: 'unlock_escape_from_the_castle',
        bgImage: R.assetsImagesIcNotificationUnlockEscapeFromTheCastle,
        modeName: S.of(context).story_mode,
        name: S.of(context).escape_from_the_castle,
        onTapNotification: (ctx, index){
          if (index == 0) {
            PageConfig.instance.popToHomeMainLineStory(context, index: 3);
          } else if(index == 1){
            onNext?.call();
          }
        }
    );
  }

  void showUnlockDetective(BuildContext context,{VoidCallback onNext}) {
    showUnlockModeNotification(
        context,
        umengKey: 'unlock_detective',
        bgImage: R.assetsImagesIcNotificationUnlockDetective,
        modeName: S.of(context).special_gameplay,
        name: S.of(context).detective,
        onTapNotification: (ctx, index){
          if (index == 0) {
            PageConfig.instance.popToHomeDetective(context);
          } else if(index == 1){
            onNext?.call();
          }
        }
    );
  }

  void showUnlockBall(BuildContext context,{VoidCallback onNext}) {
    showUnlockModeNotification(
        context,
        umengKey: 'unlock_ball',
        bgImage: R.assetsImagesIcNotificationUnlockBall,
        modeName: S.of(context).special_gameplay,
        name: S.of(context).ball,
        onTapNotification: (ctx, index){
          if (index == 0) {
            PageConfig.instance.popToHomeBall(context);
          } else if(index == 1){
            onNext?.call();
          }
        }
    );
  }
}
