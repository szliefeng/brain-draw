import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/notification/egg_split_notification/egg_split_notification.dart';
import 'package:bestBrain/notification/normal_notification/normal_notification.dart';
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
    showUnlockModeNotification(
        context,
        umengKey: 'pet_upgrade_complete',
        bgImage: R.assetsImagesIcNotificationPetBrokenBg,
        text: S.of(context).yourPetDuckIsBornGoAndSee,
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
      bgImage: R.assetsImagesIcNotificationRemindRescuePrincess,
      text:  S.of(context).story_mode + ': ' + S.of(context).rescue_princess + S.of(context).Unlocked,
    );
  }

  void showUnlockHelpLitterSister(BuildContext context, {VoidCallback onNext}) {
    BuriedPointUtils.instance.gtUnlockSystem(SystemType.story, accessoryId: 10001, accessoryName: "帮帮小姐姐");
    showUnlockModeNotification(
        context,
        umengKey: 'unlock_help_litter_sister',
        bgImage: R.assetsImagesIcNotificationRemindHelpLitterSister,
        text: S.of(context).story_mode + ': ' + S.of(context).help_litter_sister + S.of(context).Unlocked,
    );
  }

  void showUnlockDesertedIsland(BuildContext context, {VoidCallback onNext}) {
    BuriedPointUtils.instance.gtUnlockSystem(SystemType.story, accessoryId: 10002, accessoryName: "荒岛求生");
    showUnlockModeNotification(
        context,
        umengKey: 'survival_on_a_Deserted_Island',
        bgImage: R.assetsImagesIcNotificationRemindDesertedIsland,
        text: S.of(context).story_mode + ': ' + S.of(context).survivalonadesertedisland + S.of(context).Unlocked,
    );
  }

  void showUnlockPersonLife(BuildContext context, {VoidCallback onNext}) {
    BuriedPointUtils.instance.gtUnlockSystem(SystemType.story, accessoryId: 10003, accessoryName: "人的一生");
    showUnlockModeNotification(
        context,
        umengKey: 'unlock_person_life',
        bgImage: R.assetsImagesIcNotificationRemindPersonLife,
        text: S.of(context).story_mode + ': ' + S.of(context).person_life + S.of(context).Unlocked,
    );
  }

  void showUnlockEscapeFromTheCastle(BuildContext context, {VoidCallback onNext}) {
    BuriedPointUtils.instance.gtUnlockSystem(SystemType.story, accessoryId: 10004, accessoryName: "逃出荒岛");
    showUnlockModeNotification(
        context,
        umengKey: 'unlock_escape_from_the_castle',
        bgImage: R.assetsImagesIcNotificationRemindEscapeFromTheCastle,
        text: S.of(context).story_mode + ': ' + S.of(context).escape_from_the_castle + S.of(context).Unlocked,
    );
  }

  void showUnlockDetective(BuildContext context, {VoidCallback onNext}) {
    BuriedPointUtils.instance.gtUnlockSystem(SystemType.detective);

    showUnlockModeNotification(
        context,
        umengKey: 'unlock_detective',
        bgImage: R.assetsImagesIcNotificationRemindDetective,
        text: S.of(context).special_gameplay + ': ' + S.of(context).detective + S.of(context).Unlocked,
    );
  }

}
