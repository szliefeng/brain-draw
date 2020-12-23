import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/event/event_bus.dart';
import 'package:bestBrain/model/event/home_event.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/notification/egg_split_notification/egg_split_notification.dart';
import 'package:bestBrain/notification/normal_notification/normal_notification.dart';
import 'package:bestBrain/notification/pet_born_notification/pet_born_notification.dart';
import 'package:bestBrain/notification/unlock_mode_notification/unlock_mode_notification.dart';
import 'package:bestBrain/notification/unlock_remind_notification/unlock_remind_notification.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/special_buried_point_utils.dart';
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

  void showEggSplit(BuildContext context) {
    showEggSplitNotification(context, umengKey: 'egg_split', image: R.assetsImagesIcNotificationEggSplit, level: petCompleteLevel - petLevelSplit);
  }

  void showPet(BuildContext context) {
    showNormalNotification(
      context,
      umengKey: 'pet',
      image: R.assetsImagesIcNotificationPet,
      text: S.of(context).notification_pets,
      onTapNotification: (ctx, index) => PageConfig.instance.popToHomePet(ctx),
    );
  }

  void showPetBrokenNotification(BuildContext context, {VoidCallback onNext}) {
    showPetBornNotification(
      context,
      umengKey: 'pet_upgrade_complete',
      bgImage: R.assetsImagesIcNotificationPetBrokenBg,
      name: S.of(context).yourPetDuckIsBornGoAndSee,
      onTapNotification: (ctx, index) {
        if (index == 0) {
          PageConfig.instance.popToHomePet(context);
        } else if (index == 1) {
          onNext?.call();
        }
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

  void showRemindRescuePrincess(BuildContext context) {
    showUnlockRemindNotification(
      context,
      umengKey: 'remind_rescue_princess',
      bgImage: R.assetsImagesIcNotificationRemindRescuePrincess,
      modeName: S.of(context).story_mode,
      name: S.of(context).rescue_princess,
      level: 4,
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

  void showRemindDesertedIsland(BuildContext context) {
    showUnlockRemindNotification(
      context,
      umengKey: 'remind_survival_on_a_Deserted_Island',
      bgImage: R.assetsImagesIcNotificationRemindDesertedIsland,
      modeName: S.of(context).story_mode,
      name: S.of(context).survivalonadesertedisland,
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

  void showUnlockRescuePrincess(BuildContext context, {VoidCallback onNext}) {
    BuriedPointUtils.instance.gtUnlockSystem(SystemType.story, accessoryId: 10000, accessoryName: "救公主");
    showUnlockModeNotification(
      context,
      umengKey: 'unlock_rescue_princess',
      bgImage: R.assetsImagesIcNotificationUnlockRescuePrincess,
      modeName: S.of(context).story_mode,
      name: S.of(context).rescue_princess,
      onTapNotification: (ctx, index) async {
        if (index == 0) {
          var sp = await SpUtil.instance;
          var storyTutorial = sp.getBool(SharedPreferencesKeys.storyTutorial) ?? false;
          if (storyTutorial) {
            PageConfig.instance.popToHomeMainLineStory(context, index: 0);
          } else {
            PageConfig.instance.popToHomeMainLine(context);
            eventBus.fire(HomeEvent(EVENT_HOME_SHOW_STORY_TUTORIAL));
          }
        } else if (index == 1) {
          onNext?.call();
        }
      },
    );
  }

  void showUnlockHelpLitterSister(BuildContext context, {VoidCallback onNext}) {
    BuriedPointUtils.instance.gtUnlockSystem(SystemType.story, accessoryId: 10001, accessoryName: "帮帮小姐姐");
    showUnlockModeNotification(
      context,
      umengKey: 'unlock_help_litter_sister',
      bgImage: R.assetsImagesIcNotificationUnlockHelpLitterSister,
      modeName: S.of(context).story_mode,
      name: S.of(context).help_litter_sister,
      onTapNotification: (ctx, index) async {
        if (index == 0) {
          var sp = await SpUtil.instance;
          var storyTutorial = sp.getBool(SharedPreferencesKeys.storyTutorial) ?? false;
          if (storyTutorial) {
            PageConfig.instance.popToHomeMainLineStory(context, index: 1);
          } else {
            PageConfig.instance.popToHomeMainLine(context);
            eventBus.fire(HomeEvent(EVENT_HOME_SHOW_STORY_TUTORIAL));
          }
        } else if (index == 1) {
          onNext?.call();
        }
      },
    );
  }

  void showUnlockDesertedIsland(BuildContext context, {VoidCallback onNext}) {
    BuriedPointUtils.instance.gtUnlockSystem(SystemType.story, accessoryId: 10002, accessoryName: "荒岛求生");
    showUnlockModeNotification(
      context,
      umengKey: 'survival_on_a_Deserted_Island',
      bgImage: R.assetsImagesIcNotificationUnlockDesertedIsland,
      modeName: S.of(context).story_mode,
      name: S.of(context).survivalonadesertedisland,
      onTapNotification: (ctx, index) async {
        if (index == 0) {
          var sp = await SpUtil.instance;
          var storyTutorial = sp.getBool(SharedPreferencesKeys.storyTutorial) ?? false;
          if (storyTutorial) {
            PageConfig.instance.popToHomeMainLineStory(context, index: 2);
          } else {
            PageConfig.instance.popToHomeMainLine(context);
            eventBus.fire(HomeEvent(EVENT_HOME_SHOW_STORY_TUTORIAL));
          }
        } else if (index == 1) {
          onNext?.call();
        }
      },
    );
  }

  void showUnlockPersonLife(BuildContext context, {VoidCallback onNext}) {
    BuriedPointUtils.instance.gtUnlockSystem(SystemType.story, accessoryId: 10003, accessoryName: "人的一生");
    showUnlockModeNotification(
      context,
      umengKey: 'unlock_person_life',
      bgImage: R.assetsImagesIcNotificationUnlockPersonLife,
      modeName: S.of(context).story_mode,
      name: S.of(context).person_life,
      onTapNotification: (ctx, index) async {
        if (index == 0) {
          var sp = await SpUtil.instance;
          var storyTutorial = sp.getBool(SharedPreferencesKeys.storyTutorial) ?? false;
          if (storyTutorial) {
            PageConfig.instance.popToHomeMainLineStory(context, index: 3);
          } else {
            PageConfig.instance.popToHomeMainLine(context);
            eventBus.fire(HomeEvent(EVENT_HOME_SHOW_STORY_TUTORIAL));
          }
        } else if (index == 1) {
          onNext?.call();
        }
      },
    );
  }

  void showUnlockEscapeFromTheCastle(BuildContext context, {VoidCallback onNext}) {
    BuriedPointUtils.instance.gtUnlockSystem(SystemType.story, accessoryId: 10004, accessoryName: "逃出荒岛");
    showUnlockModeNotification(
      context,
      umengKey: 'unlock_escape_from_the_castle',
      bgImage: R.assetsImagesIcNotificationUnlockEscapeFromTheCastle,
      modeName: S.of(context).story_mode,
      name: S.of(context).escape_from_the_castle,
      onTapNotification: (ctx, index) async {
        if (index == 0) {
          var sp = await SpUtil.instance;
          var storyTutorial = sp.getBool(SharedPreferencesKeys.storyTutorial) ?? false;
          if (storyTutorial) {
            PageConfig.instance.popToHomeMainLineStory(context, index: 4);
          } else {
            PageConfig.instance.popToHomeMainLine(context);
            eventBus.fire(HomeEvent(EVENT_HOME_SHOW_STORY_TUTORIAL));
          }
        } else if (index == 1) {
          onNext?.call();
        }
      },
    );
  }

  void showUnlockDetective(BuildContext context, {VoidCallback onNext}) {
    showUnlockModeNotification(context, umengKey: 'unlock_detective', bgImage: R.assetsImagesIcNotificationUnlockDetective, modeName: S.of(context).special_gameplay, name: S.of(context).detective,
        onTapNotification: (ctx, index) {
      if (index == 0) {
        PageConfig.instance.popToHomeDetective(context);
      } else if (index == 1) {
        onNext?.call();
      }
    });
  }


}
