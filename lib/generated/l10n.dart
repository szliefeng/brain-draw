// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values

class S {
  S();
  
  static S current;
  
  static const AppLocalizationDelegate delegate =
    AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false) ? locale.languageCode : locale.toString();
    final localeName = Intl.canonicalizedLocale(name); 
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      S.current = S();
      
      return S.current;
    });
  } 

  static S of(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `Brain Draw`
  String get app_name {
    return Intl.message(
      'Brain Draw',
      name: 'app_name',
      desc: '',
      args: [],
    );
  }

  /// `Not now`
  String get dialog_permission_not_now {
    return Intl.message(
      'Not now',
      name: 'dialog_permission_not_now',
      desc: '',
      args: [],
    );
  }

  /// `Open Settings`
  String get dialog_permission_open_settings {
    return Intl.message(
      'Open Settings',
      name: 'dialog_permission_open_settings',
      desc: '',
      args: [],
    );
  }

  /// `{permission_name} required to access this feature`
  String dialog_permission_title(Object permission_name) {
    return Intl.message(
      '$permission_name required to access this feature',
      name: 'dialog_permission_title',
      desc: '',
      args: [permission_name],
    );
  }

  /// `Find "{app_name}" in phone and open {permission_name}`
  String dialog_permission_content(Object app_name, Object permission_name) {
    return Intl.message(
      'Find "$app_name" in phone and open $permission_name',
      name: 'dialog_permission_content',
      desc: '',
      args: [app_name, permission_name],
    );
  }

  /// `Album`
  String get permission_photos {
    return Intl.message(
      'Album',
      name: 'permission_photos',
      desc: '',
      args: [],
    );
  }

  /// `Storage`
  String get permission_storage {
    return Intl.message(
      'Storage',
      name: 'permission_storage',
      desc: '',
      args: [],
    );
  }

  /// `Camera`
  String get permission_camera {
    return Intl.message(
      'Camera',
      name: 'permission_camera',
      desc: '',
      args: [],
    );
  }

  /// `Loading`
  String get loading {
    return Intl.message(
      'Loading',
      name: 'loading',
      desc: '',
      args: [],
    );
  }

  /// `Saved`
  String get successfully {
    return Intl.message(
      'Saved',
      name: 'successfully',
      desc: '',
      args: [],
    );
  }

  /// `Instagram`
  String get instagram {
    return Intl.message(
      'Instagram',
      name: 'instagram',
      desc: '',
      args: [],
    );
  }

  /// `Facebook`
  String get facebook {
    return Intl.message(
      'Facebook',
      name: 'facebook',
      desc: '',
      args: [],
    );
  }

  /// `Twitter`
  String get twitter {
    return Intl.message(
      'Twitter',
      name: 'twitter',
      desc: '',
      args: [],
    );
  }

  /// `Other`
  String get others {
    return Intl.message(
      'Other',
      name: 'others',
      desc: '',
      args: [],
    );
  }

  /// `Please exit the app again`
  String get double_pop_tip {
    return Intl.message(
      'Please exit the app again',
      name: 'double_pop_tip',
      desc: '',
      args: [],
    );
  }

  /// `Purchase restored`
  String get restore_success {
    return Intl.message(
      'Purchase restored',
      name: 'restore_success',
      desc: '',
      args: [],
    );
  }

  /// `No new purchase found`
  String get restore_error {
    return Intl.message(
      'No new purchase found',
      name: 'restore_error',
      desc: '',
      args: [],
    );
  }

  /// `Unable to connect to iTunes Store`
  String get connect_store_error_ios {
    return Intl.message(
      'Unable to connect to iTunes Store',
      name: 'connect_store_error_ios',
      desc: '',
      args: [],
    );
  }

  /// `Unable to connect to Google Play`
  String get connect_store_error_android {
    return Intl.message(
      'Unable to connect to Google Play',
      name: 'connect_store_error_android',
      desc: '',
      args: [],
    );
  }

  /// `Query failed. Please log in to iTunes Store.`
  String get query_store_error_ios {
    return Intl.message(
      'Query failed. Please log in to iTunes Store.',
      name: 'query_store_error_ios',
      desc: '',
      args: [],
    );
  }

  /// `Query failed. Please log in to Google Play.`
  String get query_store_error_android {
    return Intl.message(
      'Query failed. Please log in to Google Play.',
      name: 'query_store_error_android',
      desc: '',
      args: [],
    );
  }

  /// `Owned`
  String get already_owned {
    return Intl.message(
      'Owned',
      name: 'already_owned',
      desc: '',
      args: [],
    );
  }

  /// `Network unavailable`
  String get network_error {
    return Intl.message(
      'Network unavailable',
      name: 'network_error',
      desc: '',
      args: [],
    );
  }

  /// `Access all features\nRemove all ads`
  String get vip_features {
    return Intl.message(
      'Access all features\nRemove all ads',
      name: 'vip_features',
      desc: '',
      args: [],
    );
  }

  /// `1 Year {price}`
  String vip_year(Object price) {
    return Intl.message(
      '1 Year $price',
      name: 'vip_year',
      desc: '',
      args: [price],
    );
  }

  /// `3 days free, then 1 year {price}`
  String vip_year_desc(Object price) {
    return Intl.message(
      '3 days free, then 1 year $price',
      name: 'vip_year_desc',
      desc: '',
      args: [price],
    );
  }

  /// `1 Month {price}`
  String vip_month(Object price) {
    return Intl.message(
      '1 Month $price',
      name: 'vip_month',
      desc: '',
      args: [price],
    );
  }

  /// `3 days free, then 1 month {price}`
  String vip_month_desc(Object price) {
    return Intl.message(
      '3 days free, then 1 month $price',
      name: 'vip_month_desc',
      desc: '',
      args: [price],
    );
  }

  /// `1 Week {price}`
  String vip_week(Object price) {
    return Intl.message(
      '1 Week $price',
      name: 'vip_week',
      desc: '',
      args: [price],
    );
  }

  /// `3 days free, then 1 week {price}`
  String vip_week_desc(Object price) {
    return Intl.message(
      '3 days free, then 1 week $price',
      name: 'vip_week_desc',
      desc: '',
      args: [price],
    );
  }

  /// `{price}`
  String vip_remove_ad(Object price) {
    return Intl.message(
      '$price',
      name: 'vip_remove_ad',
      desc: '',
      args: [price],
    );
  }

  /// `You are a VIP`
  String get vip_user_tip {
    return Intl.message(
      'You are a VIP',
      name: 'vip_user_tip',
      desc: '',
      args: [],
    );
  }

  /// `Restore Purchase`
  String get restore_purchase {
    return Intl.message(
      'Restore Purchase',
      name: 'restore_purchase',
      desc: '',
      args: [],
    );
  }

  /// `* Subscribers gain unrestricted access. \n* After the purchase is confirmed, the payment will be credited to your iTunes account. \n*Subscription will automatically renew within 24 hours before expiration date. \n* You can manage and cancel subscription in your App Store settings. \n* You can manage your subscription and turn off auto-renewal in settings any time after purchase. \n*Any unused portion from free trial, if offered, is forfeited once the subscription begins.`
  String get shop_tip_ios {
    return Intl.message(
      '* Subscribers gain unrestricted access. \n* After the purchase is confirmed, the payment will be credited to your iTunes account. \n*Subscription will automatically renew within 24 hours before expiration date. \n* You can manage and cancel subscription in your App Store settings. \n* You can manage your subscription and turn off auto-renewal in settings any time after purchase. \n*Any unused portion from free trial, if offered, is forfeited once the subscription begins.',
      name: 'shop_tip_ios',
      desc: '',
      args: [],
    );
  }

  /// `* Subscribers gain unrestricted access. \n* After the purchase is confirmed, the payment will be credited to your Google Play account. \n*Subscription will automatically renew within 24 hours before expiration date. \n* You can manage and cancel subscription in your Google Play settings. \n* You can manage your subscription and turn off auto-renewal in settings any time after purchase. \n*Any unused portion from free trial, if offered, is forfeited once the subscription begins.`
  String get shop_tip_android {
    return Intl.message(
      '* Subscribers gain unrestricted access. \n* After the purchase is confirmed, the payment will be credited to your Google Play account. \n*Subscription will automatically renew within 24 hours before expiration date. \n* You can manage and cancel subscription in your Google Play settings. \n* You can manage your subscription and turn off auto-renewal in settings any time after purchase. \n*Any unused portion from free trial, if offered, is forfeited once the subscription begins.',
      name: 'shop_tip_android',
      desc: '',
      args: [],
    );
  }

  /// `Terms of Service`
  String get terms {
    return Intl.message(
      'Terms of Service',
      name: 'terms',
      desc: '',
      args: [],
    );
  }

  /// `Privacy Policy`
  String get privacy {
    return Intl.message(
      'Privacy Policy',
      name: 'privacy',
      desc: '',
      args: [],
    );
  }

  /// `3 days free, then {price}/year. You may \ncancel at any time.`
  String lock_tip(Object price) {
    return Intl.message(
      '3 days free, then $price/year. You may \ncancel at any time.',
      name: 'lock_tip',
      desc: '',
      args: [price],
    );
  }

  /// `No ads available. Check connection and try again`
  String get no_ad_tip {
    return Intl.message(
      'No ads available. Check connection and try again',
      name: 'no_ad_tip',
      desc: '',
      args: [],
    );
  }

  /// `Share`
  String get share {
    return Intl.message(
      'Share',
      name: 'share',
      desc: '',
      args: [],
    );
  }

  /// `Ad not ready`
  String get ad_not_ready {
    return Intl.message(
      'Ad not ready',
      name: 'ad_not_ready',
      desc: '',
      args: [],
    );
  }

  /// `You're not yet eligible to unlock this`
  String get no_lock_eligible {
    return Intl.message(
      'You\'re not yet eligible to unlock this',
      name: 'no_lock_eligible',
      desc: '',
      args: [],
    );
  }

  /// `Remove ad`
  String get Remove_Ads_Discount {
    return Intl.message(
      'Remove ad',
      name: 'Remove_Ads_Discount',
      desc: '',
      args: [],
    );
  }

  /// `Remove ad`
  String get next {
    return Intl.message(
      'Remove ad',
      name: 'next',
      desc: '',
      args: [],
    );
  }

  /// `Settings`
  String get Success {
    return Intl.message(
      'Settings',
      name: 'Success',
      desc: '',
      args: [],
    );
  }

  /// `Next`
  String get OK {
    return Intl.message(
      'Next',
      name: 'OK',
      desc: '',
      args: [],
    );
  }

  /// `Success`
  String get upgrade {
    return Intl.message(
      'Success',
      name: 'upgrade',
      desc: '',
      args: [],
    );
  }

  /// `OK`
  String get vip {
    return Intl.message(
      'OK',
      name: 'vip',
      desc: '',
      args: [],
    );
  }

  /// `Upgrade`
  String get remove_ads {
    return Intl.message(
      'Upgrade',
      name: 'remove_ads',
      desc: '',
      args: [],
    );
  }

  /// `VIP`
  String get setting_set_up {
    return Intl.message(
      'VIP',
      name: 'setting_set_up',
      desc: '',
      args: [],
    );
  }

  /// `Level {level}`
  String game_level(Object level) {
    return Intl.message(
      'Level $level',
      name: 'game_level',
      desc: '',
      args: [level],
    );
  }

  /// `Clear`
  String get game_clear {
    return Intl.message(
      'Clear',
      name: 'game_clear',
      desc: '',
      args: [],
    );
  }

  /// `Hint`
  String get game_hint {
    return Intl.message(
      'Hint',
      name: 'game_hint',
      desc: '',
      args: [],
    );
  }

  /// `Open the world with your mind`
  String get splash_bottom_text {
    return Intl.message(
      'Open the world with your mind',
      name: 'splash_bottom_text',
      desc: '',
      args: [],
    );
  }

  /// `Music`
  String get setting_music {
    return Intl.message(
      'Music',
      name: 'setting_music',
      desc: '',
      args: [],
    );
  }

  /// `Rating`
  String get setting_rating {
    return Intl.message(
      'Rating',
      name: 'setting_rating',
      desc: '',
      args: [],
    );
  }

  /// `Feedback`
  String get setting_feedback {
    return Intl.message(
      'Feedback',
      name: 'setting_feedback',
      desc: '',
      args: [],
    );
  }

  /// `Draw missing parts (marked in red) to clear the level!`
  String get justDrawMissing {
    return Intl.message(
      'Draw missing parts (marked in red) to clear the level!',
      name: 'justDrawMissing',
      desc: '',
      args: [],
    );
  }

  /// `Invitation`
  String get invitationLetter {
    return Intl.message(
      'Invitation',
      name: 'invitationLetter',
      desc: '',
      args: [],
    );
  }

  /// `If you like our app, \nplease take the time to rate it.`
  String get rating_dialog_text {
    return Intl.message(
      'If you like our app, \nplease take the time to rate it.',
      name: 'rating_dialog_text',
      desc: '',
      args: [],
    );
  }

  /// `Go Now`
  String get ratingGoNow {
    return Intl.message(
      'Go Now',
      name: 'ratingGoNow',
      desc: '',
      args: [],
    );
  }

  /// `Pass All`
  String get passAll {
    return Intl.message(
      'Pass All',
      name: 'passAll',
      desc: '',
      args: [],
    );
  }

  /// `"More exciting features \ncoming soon!"`
  String get game_complete_stay_tuned {
    return Intl.message(
      '"More exciting features \ncoming soon!"',
      name: 'game_complete_stay_tuned',
      desc: '',
      args: [],
    );
  }

  /// `Back to Home`
  String get backHome {
    return Intl.message(
      'Back to Home',
      name: 'backHome',
      desc: '',
      args: [],
    );
  }

  /// `Restart`
  String get startAgain {
    return Intl.message(
      'Restart',
      name: 'startAgain',
      desc: '',
      args: [],
    );
  }

  /// `No more tips`
  String get noMoreTips {
    return Intl.message(
      'No more tips',
      name: 'noMoreTips',
      desc: '',
      args: [],
    );
  }

  /// `Store`
  String get store {
    return Intl.message(
      'Store',
      name: 'store',
      desc: '',
      args: [],
    );
  }

  /// `Buy`
  String get buy {
    return Intl.message(
      'Buy',
      name: 'buy',
      desc: '',
      args: [],
    );
  }

  /// `No ads`
  String get noAds {
    return Intl.message(
      'No ads',
      name: 'noAds',
      desc: '',
      args: [],
    );
  }

  /// `Skip`
  String get skip {
    return Intl.message(
      'Skip',
      name: 'skip',
      desc: '',
      args: [],
    );
  }

  /// `Incorrect!`
  String get wrongAnswer {
    return Intl.message(
      'Incorrect!',
      name: 'wrongAnswer',
      desc: '',
      args: [],
    );
  }

  /// `Correct, but wrong location!`
  String get correctButWrongLocation {
    return Intl.message(
      'Correct, but wrong location!',
      name: 'correctButWrongLocation',
      desc: '',
      args: [],
    );
  }

  /// `{count} items required to skip this level`
  String Takes1PropsToSkipLevel(Object count) {
    return Intl.message(
      '$count items required to skip this level',
      name: 'Takes1PropsToSkipLevel',
      desc: '',
      args: [count],
    );
  }

  /// `Language`
  String get setting_language {
    return Intl.message(
      'Language',
      name: 'setting_language',
      desc: '',
      args: [],
    );
  }

  /// `I can!`
  String get iCan {
    return Intl.message(
      'I can!',
      name: 'iCan',
      desc: '',
      args: [],
    );
  }

  /// `Go`
  String get go {
    return Intl.message(
      'Go',
      name: 'go',
      desc: '',
      args: [],
    );
  }

  /// `Hint`
  String get prompt {
    return Intl.message(
      'Hint',
      name: 'prompt',
      desc: '',
      args: [],
    );
  }

  /// `Loading...`
  String get pleaseWait {
    return Intl.message(
      'Loading...',
      name: 'pleaseWait',
      desc: '',
      args: [],
    );
  }

  /// `Play`
  String get goPlay {
    return Intl.message(
      'Play',
      name: 'goPlay',
      desc: '',
      args: [],
    );
  }

  /// `Back`
  String get reward_dialog_return {
    return Intl.message(
      'Back',
      name: 'reward_dialog_return',
      desc: '',
      args: [],
    );
  }

  /// `Bingo!`
  String get bingo {
    return Intl.message(
      'Bingo!',
      name: 'bingo',
      desc: '',
      args: [],
    );
  }

  /// `Under development...`
  String get underDevelopment {
    return Intl.message(
      'Under development...',
      name: 'underDevelopment',
      desc: '',
      args: [],
    );
  }

  /// `Sign In`
  String get signIn {
    return Intl.message(
      'Sign In',
      name: 'signIn',
      desc: '',
      args: [],
    );
  }

  /// `Day {index}`
  String signInIndexDay(Object index) {
    return Intl.message(
      'Day $index',
      name: 'signInIndexDay',
      desc: '',
      args: [index],
    );
  }

  /// `Open`
  String get open {
    return Intl.message(
      'Open',
      name: 'open',
      desc: '',
      args: [],
    );
  }

  /// `Which of the following features do you want?`
  String get whichOfTheFollowingFunctionsDoYouWant {
    return Intl.message(
      'Which of the following features do you want?',
      name: 'whichOfTheFollowingFunctionsDoYouWant',
      desc: '',
      args: [],
    );
  }

  /// `Multiplayer Mode`
  String get multiplayerMode {
    return Intl.message(
      'Multiplayer Mode',
      name: 'multiplayerMode',
      desc: '',
      args: [],
    );
  }

  /// `Story Mode`
  String get storyMode {
    return Intl.message(
      'Story Mode',
      name: 'storyMode',
      desc: '',
      args: [],
    );
  }

  /// `Both`
  String get needBoth {
    return Intl.message(
      'Both',
      name: 'needBoth',
      desc: '',
      args: [],
    );
  }

  /// `I cleared the level. Can you?`
  String get iHavePassedTheLevelSeeWhoIsSmarter {
    return Intl.message(
      'I cleared the level. Can you?',
      name: 'iHavePassedTheLevelSeeWhoIsSmarter',
      desc: '',
      args: [],
    );
  }

  /// `Draw`
  String get draw {
    return Intl.message(
      'Draw',
      name: 'draw',
      desc: '',
      args: [],
    );
  }

  /// `Claim`
  String get receive {
    return Intl.message(
      'Claim',
      name: 'receive',
      desc: '',
      args: [],
    );
  }

  /// `Incorrect. My guess is `
  String get titleGuessIs {
    return Intl.message(
      'Incorrect. My guess is ',
      name: 'titleGuessIs',
      desc: '',
      args: [],
    );
  }

  /// `You beat a {label} user!`
  String youBeatLabelOfPeople(Object label) {
    return Intl.message(
      'You beat a $label user!',
      name: 'youBeatLabelOfPeople',
      desc: '',
      args: [label],
    );
  }

  /// `Draw`
  String get drawIt {
    return Intl.message(
      'Draw',
      name: 'drawIt',
      desc: '',
      args: [],
    );
  }

  /// `Missing`
  String get deficiency {
    return Intl.message(
      'Missing',
      name: 'deficiency',
      desc: '',
      args: [],
    );
  }

  /// `Parts to clear level`
  String get canPassABarrier {
    return Intl.message(
      'Parts to clear level',
      name: 'canPassABarrier',
      desc: '',
      args: [],
    );
  }

  /// `Just a bit more`
  String get PoorLittle {
    return Intl.message(
      'Just a bit more',
      name: 'PoorLittle',
      desc: '',
      args: [],
    );
  }

  /// `Almost there`
  String get almostRight {
    return Intl.message(
      'Almost there',
      name: 'almostRight',
      desc: '',
      args: [],
    );
  }

  /// `Getting closer to the answer`
  String get furtherAwayFromTheAnswer {
    return Intl.message(
      'Getting closer to the answer',
      name: 'furtherAwayFromTheAnswer',
      desc: '',
      args: [],
    );
  }

  /// `Probably wrong`
  String get HowIsThatPossible {
    return Intl.message(
      'Probably wrong',
      name: 'HowIsThatPossible',
      desc: '',
      args: [],
    );
  }

  /// `Put them together`
  String get letThemTogether {
    return Intl.message(
      'Put them together',
      name: 'letThemTogether',
      desc: '',
      args: [],
    );
  }

  /// `Draw suspect`
  String get drawTheSuspect {
    return Intl.message(
      'Draw suspect',
      name: 'drawTheSuspect',
      desc: '',
      args: [],
    );
  }

  /// `Tattoo people`
  String get helpPeopleTattoo {
    return Intl.message(
      'Tattoo people',
      name: 'helpPeopleTattoo',
      desc: '',
      args: [],
    );
  }

  /// `Vibrate`
  String get setting_vibration {
    return Intl.message(
      'Vibrate',
      name: 'setting_vibration',
      desc: '',
      args: [],
    );
  }

  /// `Thank you for your suggestions`
  String get thanksAdvice {
    return Intl.message(
      'Thank you for your suggestions',
      name: 'thanksAdvice',
      desc: '',
      args: [],
    );
  }

  /// `Which image do you like better?`
  String get whichImageDoYouLikeBetter {
    return Intl.message(
      'Which image do you like better?',
      name: 'whichImageDoYouLikeBetter',
      desc: '',
      args: [],
    );
  }

  /// `Area limit`
  String get area_limit {
    return Intl.message(
      'Area limit',
      name: 'area_limit',
      desc: '',
      args: [],
    );
  }

  /// `No area limit`
  String get area_not_limit {
    return Intl.message(
      'No area limit',
      name: 'area_not_limit',
      desc: '',
      args: [],
    );
  }

  /// `Main`
  String get mainLine {
    return Intl.message(
      'Main',
      name: 'mainLine',
      desc: '',
      args: [],
    );
  }

  /// `Developing`
  String get developing {
    return Intl.message(
      'Developing',
      name: 'developing',
      desc: '',
      args: [],
    );
  }

  /// `Level`
  String get level {
    return Intl.message(
      'Level',
      name: 'level',
      desc: '',
      args: [],
    );
  }

  /// `Story`
  String get story {
    return Intl.message(
      'Story',
      name: 'story',
      desc: '',
      args: [],
    );
  }

  /// `To be continued...`
  String get toBeContinued {
    return Intl.message(
      'To be continued...',
      name: 'toBeContinued',
      desc: '',
      args: [],
    );
  }

  /// `Would you like us to do more stories?`
  String get doYouLikeStoriesLikeThisWeNeedToDo {
    return Intl.message(
      'Would you like us to do more stories?',
      name: 'doYouLikeStoriesLikeThisWeNeedToDo',
      desc: '',
      args: [],
    );
  }

  /// `Very much`
  String get veryNecessary {
    return Intl.message(
      'Very much',
      name: 'veryNecessary',
      desc: '',
      args: [],
    );
  }

  /// `Yes`
  String get need {
    return Intl.message(
      'Yes',
      name: 'need',
      desc: '',
      args: [],
    );
  }

  /// `No`
  String get neither {
    return Intl.message(
      'No',
      name: 'neither',
      desc: '',
      args: [],
    );
  }

  /// `Play again`
  String get playAgain {
    return Intl.message(
      'Play again',
      name: 'playAgain',
      desc: '',
      args: [],
    );
  }

  /// `Enable Story Mode?`
  String get whetherToOpenTheStoryMode {
    return Intl.message(
      'Enable Story Mode?',
      name: 'whetherToOpenTheStoryMode',
      desc: '',
      args: [],
    );
  }

  /// `Yes`
  String get yes {
    return Intl.message(
      'Yes',
      name: 'yes',
      desc: '',
      args: [],
    );
  }

  /// `No`
  String get no {
    return Intl.message(
      'No',
      name: 'no',
      desc: '',
      args: [],
    );
  }

  /// `Continue`
  String get continueToPlay {
    return Intl.message(
      'Continue',
      name: 'continueToPlay',
      desc: '',
      args: [],
    );
  }

  /// `Quit`
  String get exitGame {
    return Intl.message(
      'Quit',
      name: 'exitGame',
      desc: '',
      args: [],
    );
  }

  /// `Animation`
  String get cartoon {
    return Intl.message(
      'Animation',
      name: 'cartoon',
      desc: '',
      args: [],
    );
  }

  /// `Sometime I right, sometime I'm wrong`
  String get sometimesImRightAndSometimesImWrong {
    return Intl.message(
      'Sometime I right, sometime I\'m wrong',
      name: 'sometimesImRightAndSometimesImWrong',
      desc: '',
      args: [],
    );
  }

  /// `Ball`
  String get ball {
    return Intl.message(
      'Ball',
      name: 'ball',
      desc: '',
      args: [],
    );
  }

  /// `Next`
  String get next_2 {
    return Intl.message(
      'Next',
      name: 'next_2',
      desc: '',
      args: [],
    );
  }

  /// `Done`
  String get done {
    return Intl.message(
      'Done',
      name: 'done',
      desc: '',
      args: [],
    );
  }

  /// `Arrest`
  String get arrest {
    return Intl.message(
      'Arrest',
      name: 'arrest',
      desc: '',
      args: [],
    );
  }

  /// `Guilty`
  String get guilty {
    return Intl.message(
      'Guilty',
      name: 'guilty',
      desc: '',
      args: [],
    );
  }

  /// `Got the wrong guy!`
  String get got_the_wrong_man {
    return Intl.message(
      'Got the wrong guy!',
      name: 'got_the_wrong_man',
      desc: '',
      args: [],
    );
  }

  /// `Try again`
  String get try_again {
    return Intl.message(
      'Try again',
      name: 'try_again',
      desc: '',
      args: [],
    );
  }

  /// `Restart`
  String get restart {
    return Intl.message(
      'Restart',
      name: 'restart',
      desc: '',
      args: [],
    );
  }

  /// `Next Case`
  String get next_case {
    return Intl.message(
      'Next Case',
      name: 'next_case',
      desc: '',
      args: [],
    );
  }

  /// `Clear`
  String get clear {
    return Intl.message(
      'Clear',
      name: 'clear',
      desc: '',
      args: [],
    );
  }

  /// `Great Detective`
  String get detective {
    return Intl.message(
      'Great Detective',
      name: 'detective',
      desc: '',
      args: [],
    );
  }

  /// `Case`
  String get task {
    return Intl.message(
      'Case',
      name: 'task',
      desc: '',
      args: [],
    );
  }

  /// `No case`
  String get no_task {
    return Intl.message(
      'No case',
      name: 'no_task',
      desc: '',
      args: [],
    );
  }

  /// `"More exciting features coming soon!"`
  String get no_task_desc {
    return Intl.message(
      '"More exciting features coming soon!"',
      name: 'no_task_desc',
      desc: '',
      args: [],
    );
  }

  /// `Whodunit?`
  String get who_did_it {
    return Intl.message(
      'Whodunit?',
      name: 'who_did_it',
      desc: '',
      args: [],
    );
  }

  /// `Tutorial`
  String get detective_title_1 {
    return Intl.message(
      'Tutorial',
      name: 'detective_title_1',
      desc: '',
      args: [],
    );
  }

  /// `He's in a striped T-shirt (draw a striped T-shirt below)`
  String get detective_desc_1_1 {
    return Intl.message(
      'He\'s in a striped T-shirt (draw a striped T-shirt below)',
      name: 'detective_desc_1_1',
      desc: '',
      args: [],
    );
  }

  /// `He also wears blue eyeglasses! (draw eyeglasses below)`
  String get detective_desc_1_2 {
    return Intl.message(
      'He also wears blue eyeglasses! (draw eyeglasses below)',
      name: 'detective_desc_1_2',
      desc: '',
      args: [],
    );
  }

  /// `Doll Thief`
  String get detective_title_2 {
    return Intl.message(
      'Doll Thief',
      name: 'detective_title_2',
      desc: '',
      args: [],
    );
  }

  /// `He looked tall`
  String get detective_desc_2_1 {
    return Intl.message(
      'He looked tall',
      name: 'detective_desc_2_1',
      desc: '',
      args: [],
    );
  }

  /// `And has a blond Mohawk`
  String get detective_desc_2_2 {
    return Intl.message(
      'And has a blond Mohawk',
      name: 'detective_desc_2_2',
      desc: '',
      args: [],
    );
  }

  /// `Wears black jacket`
  String get detective_desc_2_3 {
    return Intl.message(
      'Wears black jacket',
      name: 'detective_desc_2_3',
      desc: '',
      args: [],
    );
  }

  /// `Antique Scammer`
  String get detective_title_3 {
    return Intl.message(
      'Antique Scammer',
      name: 'detective_title_3',
      desc: '',
      args: [],
    );
  }

  /// `Has very dark skin`
  String get detective_desc_3_1 {
    return Intl.message(
      'Has very dark skin',
      name: 'detective_desc_3_1',
      desc: '',
      args: [],
    );
  }

  /// `Wears a brown hat`
  String get detective_desc_3_2 {
    return Intl.message(
      'Wears a brown hat',
      name: 'detective_desc_3_2',
      desc: '',
      args: [],
    );
  }

  /// `Mean Impersonator`
  String get detective_title_4 {
    return Intl.message(
      'Mean Impersonator',
      name: 'detective_title_4',
      desc: '',
      args: [],
    );
  }

  /// `The pretender wore a neck tie`
  String get detective_desc_4_1 {
    return Intl.message(
      'The pretender wore a neck tie',
      name: 'detective_desc_4_1',
      desc: '',
      args: [],
    );
  }

  /// `Wears brown shoes`
  String get detective_desc_4_2 {
    return Intl.message(
      'Wears brown shoes',
      name: 'detective_desc_4_2',
      desc: '',
      args: [],
    );
  }

  /// `Yellow shirt`
  String get detective_desc_4_3 {
    return Intl.message(
      'Yellow shirt',
      name: 'detective_desc_4_3',
      desc: '',
      args: [],
    );
  }

  /// `Sexy Con Woman`
  String get detective_title_5 {
    return Intl.message(
      'Sexy Con Woman',
      name: 'detective_title_5',
      desc: '',
      args: [],
    );
  }

  /// `She has long hair`
  String get detective_desc_5_1 {
    return Intl.message(
      'She has long hair',
      name: 'detective_desc_5_1',
      desc: '',
      args: [],
    );
  }

  /// `She wears yellow eyeglasses`
  String get detective_desc_5_2 {
    return Intl.message(
      'She wears yellow eyeglasses',
      name: 'detective_desc_5_2',
      desc: '',
      args: [],
    );
  }

  /// `In a little black dress`
  String get detective_desc_5_3 {
    return Intl.message(
      'In a little black dress',
      name: 'detective_desc_5_3',
      desc: '',
      args: [],
    );
  }

  /// `Toy Robber`
  String get detective_title_6 {
    return Intl.message(
      'Toy Robber',
      name: 'detective_title_6',
      desc: '',
      args: [],
    );
  }

  /// `The robber is in a striped outfit`
  String get detective_desc_6_1 {
    return Intl.message(
      'The robber is in a striped outfit',
      name: 'detective_desc_6_1',
      desc: '',
      args: [],
    );
  }

  /// `The robber has a scarf`
  String get detective_desc_6_2 {
    return Intl.message(
      'The robber has a scarf',
      name: 'detective_desc_6_2',
      desc: '',
      args: [],
    );
  }

  /// `Short in height`
  String get detective_desc_6_3 {
    return Intl.message(
      'Short in height',
      name: 'detective_desc_6_3',
      desc: '',
      args: [],
    );
  }

  /// `Swimming Bandit`
  String get detective_title_7 {
    return Intl.message(
      'Swimming Bandit',
      name: 'detective_title_7',
      desc: '',
      args: [],
    );
  }

  /// `The bandit swam across the river`
  String get detective_desc_7_1 {
    return Intl.message(
      'The bandit swam across the river',
      name: 'detective_desc_7_1',
      desc: '',
      args: [],
    );
  }

  /// `The bandit is in a brown coat`
  String get detective_desc_7_2 {
    return Intl.message(
      'The bandit is in a brown coat',
      name: 'detective_desc_7_2',
      desc: '',
      args: [],
    );
  }

  /// `Has a long pair of mustaches`
  String get detective_desc_7_3 {
    return Intl.message(
      'Has a long pair of mustaches',
      name: 'detective_desc_7_3',
      desc: '',
      args: [],
    );
  }

  /// `Underwear Bandit`
  String get detective_title_8 {
    return Intl.message(
      'Underwear Bandit',
      name: 'detective_title_8',
      desc: '',
      args: [],
    );
  }

  /// `I believe the suspect wears a blue or green top`
  String get detective_desc_8_1 {
    return Intl.message(
      'I believe the suspect wears a blue or green top',
      name: 'detective_desc_8_1',
      desc: '',
      args: [],
    );
  }

  /// `Has freckles`
  String get detective_desc_8_2 {
    return Intl.message(
      'Has freckles',
      name: 'detective_desc_8_2',
      desc: '',
      args: [],
    );
  }

  /// `Wears a pair of glasses`
  String get detective_desc_8_3 {
    return Intl.message(
      'Wears a pair of glasses',
      name: 'detective_desc_8_3',
      desc: '',
      args: [],
    );
  }

  /// `Dirty Scoundrel`
  String get detective_title_9 {
    return Intl.message(
      'Dirty Scoundrel',
      name: 'detective_title_9',
      desc: '',
      args: [],
    );
  }

  /// `The scoundrel covered his neck`
  String get detective_desc_9_1 {
    return Intl.message(
      'The scoundrel covered his neck',
      name: 'detective_desc_9_1',
      desc: '',
      args: [],
    );
  }

  /// `Black-skinned`
  String get detective_desc_9_2 {
    return Intl.message(
      'Black-skinned',
      name: 'detective_desc_9_2',
      desc: '',
      args: [],
    );
  }

  /// `Ears are plugged with something`
  String get detective_desc_9_3 {
    return Intl.message(
      'Ears are plugged with something',
      name: 'detective_desc_9_3',
      desc: '',
      args: [],
    );
  }

  /// `Shriveled Corpse`
  String get detective_title_10 {
    return Intl.message(
      'Shriveled Corpse',
      name: 'detective_title_10',
      desc: '',
      args: [],
    );
  }

  /// `In black costume`
  String get detective_desc_10_1 {
    return Intl.message(
      'In black costume',
      name: 'detective_desc_10_1',
      desc: '',
      args: [],
    );
  }

  /// `Short hair`
  String get detective_desc_10_2 {
    return Intl.message(
      'Short hair',
      name: 'detective_desc_10_2',
      desc: '',
      args: [],
    );
  }

  /// `Unique teeth`
  String get detective_desc_10_3 {
    return Intl.message(
      'Unique teeth',
      name: 'detective_desc_10_3',
      desc: '',
      args: [],
    );
  }

  /// `Mean Passerby`
  String get detective_title_11 {
    return Intl.message(
      'Mean Passerby',
      name: 'detective_title_11',
      desc: '',
      args: [],
    );
  }

  /// `Wears a western hat`
  String get detective_desc_11_1 {
    return Intl.message(
      'Wears a western hat',
      name: 'detective_desc_11_1',
      desc: '',
      args: [],
    );
  }

  /// `In a blue outfit`
  String get detective_desc_11_2 {
    return Intl.message(
      'In a blue outfit',
      name: 'detective_desc_11_2',
      desc: '',
      args: [],
    );
  }

  /// `Has a yellow scarf`
  String get detective_desc_11_3 {
    return Intl.message(
      'Has a yellow scarf',
      name: 'detective_desc_11_3',
      desc: '',
      args: [],
    );
  }

  /// `Armed Bank Robbery`
  String get detective_title_12 {
    return Intl.message(
      'Armed Bank Robbery',
      name: 'detective_title_12',
      desc: '',
      args: [],
    );
  }

  /// `The suspect has a goatee`
  String get detective_desc_12_1 {
    return Intl.message(
      'The suspect has a goatee',
      name: 'detective_desc_12_1',
      desc: '',
      args: [],
    );
  }

  /// `Wears brown jacket`
  String get detective_desc_12_2 {
    return Intl.message(
      'Wears brown jacket',
      name: 'detective_desc_12_2',
      desc: '',
      args: [],
    );
  }

  /// `Looks very gentle`
  String get detective_desc_12_3 {
    return Intl.message(
      'Looks very gentle',
      name: 'detective_desc_12_3',
      desc: '',
      args: [],
    );
  }

  /// `Hot Crook`
  String get detective_title_13 {
    return Intl.message(
      'Hot Crook',
      name: 'detective_title_13',
      desc: '',
      args: [],
    );
  }

  /// `The crook has long hair`
  String get detective_desc_13_1 {
    return Intl.message(
      'The crook has long hair',
      name: 'detective_desc_13_1',
      desc: '',
      args: [],
    );
  }

  /// `Wears a pretty short skirt`
  String get detective_desc_13_2 {
    return Intl.message(
      'Wears a pretty short skirt',
      name: 'detective_desc_13_2',
      desc: '',
      args: [],
    );
  }

  /// `In very high heels`
  String get detective_desc_13_3 {
    return Intl.message(
      'In very high heels',
      name: 'detective_desc_13_3',
      desc: '',
      args: [],
    );
  }

  /// `Cinema Assault`
  String get detective_title_14 {
    return Intl.message(
      'Cinema Assault',
      name: 'detective_title_14',
      desc: '',
      args: [],
    );
  }

  /// `The attacker wears a cap`
  String get detective_desc_14_1 {
    return Intl.message(
      'The attacker wears a cap',
      name: 'detective_desc_14_1',
      desc: '',
      args: [],
    );
  }

  /// `Has a very mean look`
  String get detective_desc_14_2 {
    return Intl.message(
      'Has a very mean look',
      name: 'detective_desc_14_2',
      desc: '',
      args: [],
    );
  }

  /// `Dressed in green from head to toe`
  String get detective_desc_14_3 {
    return Intl.message(
      'Dressed in green from head to toe',
      name: 'detective_desc_14_3',
      desc: '',
      args: [],
    );
  }

  /// `Devious Store Clerk`
  String get detective_title_15 {
    return Intl.message(
      'Devious Store Clerk',
      name: 'detective_title_15',
      desc: '',
      args: [],
    );
  }

  /// `The suspect wears green costume`
  String get detective_desc_15_1 {
    return Intl.message(
      'The suspect wears green costume',
      name: 'detective_desc_15_1',
      desc: '',
      args: [],
    );
  }

  /// `Cannot make out the suspect's face`
  String get detective_desc_15_2 {
    return Intl.message(
      'Cannot make out the suspect\'s face',
      name: 'detective_desc_15_2',
      desc: '',
      args: [],
    );
  }

  /// `Wears square eyeglasses`
  String get detective_desc_15_3 {
    return Intl.message(
      'Wears square eyeglasses',
      name: 'detective_desc_15_3',
      desc: '',
      args: [],
    );
  }

  /// `Stolen Silk Scar`
  String get detective_title_16 {
    return Intl.message(
      'Stolen Silk Scar',
      name: 'detective_title_16',
      desc: '',
      args: [],
    );
  }

  /// `The robber wears a silk scarf`
  String get detective_desc_16_1 {
    return Intl.message(
      'The robber wears a silk scarf',
      name: 'detective_desc_16_1',
      desc: '',
      args: [],
    );
  }

  /// `In a red outfit`
  String get detective_desc_16_2 {
    return Intl.message(
      'In a red outfit',
      name: 'detective_desc_16_2',
      desc: '',
      args: [],
    );
  }

  /// `Mean Neighbor`
  String get detective_title_17 {
    return Intl.message(
      'Mean Neighbor',
      name: 'detective_title_17',
      desc: '',
      args: [],
    );
  }

  /// `Wears a suspender dress`
  String get detective_desc_17_1 {
    return Intl.message(
      'Wears a suspender dress',
      name: 'detective_desc_17_1',
      desc: '',
      args: [],
    );
  }

  /// `Has a smile`
  String get detective_desc_17_2 {
    return Intl.message(
      'Has a smile',
      name: 'detective_desc_17_2',
      desc: '',
      args: [],
    );
  }

  /// `Wears a pretty hat with bowtie`
  String get detective_desc_17_3 {
    return Intl.message(
      'Wears a pretty hat with bowtie',
      name: 'detective_desc_17_3',
      desc: '',
      args: [],
    );
  }

  /// `Crazy Bomber`
  String get detective_title_18 {
    return Intl.message(
      'Crazy Bomber',
      name: 'detective_title_18',
      desc: '',
      args: [],
    );
  }

  /// `The lunatic wears a striped top`
  String get detective_desc_18_1 {
    return Intl.message(
      'The lunatic wears a striped top',
      name: 'detective_desc_18_1',
      desc: '',
      args: [],
    );
  }

  /// `Has a facial mask`
  String get detective_desc_18_2 {
    return Intl.message(
      'Has a facial mask',
      name: 'detective_desc_18_2',
      desc: '',
      args: [],
    );
  }

  /// `Has a big, dense Afro`
  String get detective_desc_18_3 {
    return Intl.message(
      'Has a big, dense Afro',
      name: 'detective_desc_18_3',
      desc: '',
      args: [],
    );
  }

  /// `Nervous Suspect`
  String get detective_title_19 {
    return Intl.message(
      'Nervous Suspect',
      name: 'detective_title_19',
      desc: '',
      args: [],
    );
  }

  /// `The suspect doesn't look happy`
  String get detective_desc_19_1 {
    return Intl.message(
      'The suspect doesn\'t look happy',
      name: 'detective_desc_19_1',
      desc: '',
      args: [],
    );
  }

  /// `Hair parted in the middle`
  String get detective_desc_19_2 {
    return Intl.message(
      'Hair parted in the middle',
      name: 'detective_desc_19_2',
      desc: '',
      args: [],
    );
  }

  /// `Wears a cozy sweater`
  String get detective_desc_19_3 {
    return Intl.message(
      'Wears a cozy sweater',
      name: 'detective_desc_19_3',
      desc: '',
      args: [],
    );
  }

  /// `Valentine's Day Murder`
  String get detective_title_20 {
    return Intl.message(
      'Valentine\'s Day Murder',
      name: 'detective_title_20',
      desc: '',
      args: [],
    );
  }

  /// `The killer wears a brown or green sweater`
  String get detective_desc_20_1 {
    return Intl.message(
      'The killer wears a brown or green sweater',
      name: 'detective_desc_20_1',
      desc: '',
      args: [],
    );
  }

  /// `He is very hairy`
  String get detective_desc_20_2 {
    return Intl.message(
      'He is very hairy',
      name: 'detective_desc_20_2',
      desc: '',
      args: [],
    );
  }

  /// `Skin is very, very dark`
  String get detective_desc_20_3 {
    return Intl.message(
      'Skin is very, very dark',
      name: 'detective_desc_20_3',
      desc: '',
      args: [],
    );
  }

  /// `Must unlock previous item`
  String get pleaseUnlockThePreviousItemFirst {
    return Intl.message(
      'Must unlock previous item',
      name: 'pleaseUnlockThePreviousItemFirst',
      desc: '',
      args: [],
    );
  }

  /// `Equip`
  String get equipment {
    return Intl.message(
      'Equip',
      name: 'equipment',
      desc: '',
      args: [],
    );
  }

  /// `Equipped`
  String get equipped {
    return Intl.message(
      'Equipped',
      name: 'equipped',
      desc: '',
      args: [],
    );
  }

  /// `Unlock`
  String get unlock {
    return Intl.message(
      'Unlock',
      name: 'unlock',
      desc: '',
      args: [],
    );
  }

  /// `Not enough coins`
  String get notEnoughCoins {
    return Intl.message(
      'Not enough coins',
      name: 'notEnoughCoins',
      desc: '',
      args: [],
    );
  }

  /// `Get 5 coins for every level cleared`
  String get everyTimeYouPassALevelYouWillGet5 {
    return Intl.message(
      'Get 5 coins for every level cleared',
      name: 'everyTimeYouPassALevelYouWillGet5',
      desc: '',
      args: [],
    );
  }

  /// `Close`
  String get close {
    return Intl.message(
      'Close',
      name: 'close',
      desc: '',
      args: [],
    );
  }

  /// `Cannot wear`
  String get cant_wear {
    return Intl.message(
      'Cannot wear',
      name: 'cant_wear',
      desc: '',
      args: [],
    );
  }

  /// `May be grown after level {level}!`
  String pet_level_progress(Object level) {
    return Intl.message(
      'May be grown after level $level!',
      name: 'pet_level_progress',
      desc: '',
      args: [level],
    );
  }

  /// `May be grown after level {level}! Grow Your Pet`
  String it_can_grow_out_after(Object level) {
    return Intl.message(
      'May be grown after level $level! Grow Your Pet',
      name: 'it_can_grow_out_after',
      desc: '',
      args: [level],
    );
  }

  /// `Go`
  String get go_see {
    return Intl.message(
      'Go',
      name: 'go_see',
      desc: '',
      args: [],
    );
  }

  /// `The egg is about to hatch. Check it out.`
  String get see_pet_tip {
    return Intl.message(
      'The egg is about to hatch. Check it out.',
      name: 'see_pet_tip',
      desc: '',
      args: [],
    );
  }

  /// `Time's up`
  String get timeUp {
    return Intl.message(
      'Time\'s up',
      name: 'timeUp',
      desc: '',
      args: [],
    );
  }

  /// `Clear `
  String get notification_pass {
    return Intl.message(
      'Clear ',
      name: 'notification_pass',
      desc: '',
      args: [],
    );
  }

  /// `more levels for pets`
  String get notification_more_levels {
    return Intl.message(
      'more levels for pets',
      name: 'notification_more_levels',
      desc: '',
      args: [],
    );
  }

  /// `Check out the many pet costumes`
  String get notification_pets {
    return Intl.message(
      'Check out the many pet costumes',
      name: 'notification_pets',
      desc: '',
      args: [],
    );
  }

  /// `I can help you after I'm born`
  String get iCanHelpYouAfterBirth {
    return Intl.message(
      'I can help you after I\'m born',
      name: 'iCanHelpYouAfterBirth',
      desc: '',
      args: [],
    );
  }

  /// `Deny`
  String get egg_broken_no {
    return Intl.message(
      'Deny',
      name: 'egg_broken_no',
      desc: '',
      args: [],
    );
  }

  /// `Continue?`
  String get pet_continue {
    return Intl.message(
      'Continue?',
      name: 'pet_continue',
      desc: '',
      args: [],
    );
  }

  /// `Challenge in new mode`
  String get new_mode_challenge {
    return Intl.message(
      'Challenge in new mode',
      name: 'new_mode_challenge',
      desc: '',
      args: [],
    );
  }

  /// `Pet`
  String get pet {
    return Intl.message(
      'Pet',
      name: 'pet',
      desc: '',
      args: [],
    );
  }

  /// `Pet Duck`
  String get pet_duck {
    return Intl.message(
      'Pet Duck',
      name: 'pet_duck',
      desc: '',
      args: [],
    );
  }

  /// `Coin conversion rate is `
  String get the_conversion {
    return Intl.message(
      'Coin conversion rate is ',
      name: 'the_conversion',
      desc: '',
      args: [],
    );
  }

  /// `, and other `
  String get and_an_additional {
    return Intl.message(
      ', and other ',
      name: 'and_an_additional',
      desc: '',
      args: [],
    );
  }

  /// `for free coins`
  String get of_gold_coins {
    return Intl.message(
      'for free coins',
      name: 'of_gold_coins',
      desc: '',
      args: [],
    );
  }

  /// `Your pet will hatch here!`
  String get home_tutorial_step1 {
    return Intl.message(
      'Your pet will hatch here!',
      name: 'home_tutorial_step1',
      desc: '',
      args: [],
    );
  }

  /// `Two different modes available`
  String get home_tutorial_step2 {
    return Intl.message(
      'Two different modes available',
      name: 'home_tutorial_step2',
      desc: '',
      args: [],
    );
  }

  /// `Play now!`
  String get home_tutorial_step3 {
    return Intl.message(
      'Play now!',
      name: 'home_tutorial_step3',
      desc: '',
      args: [],
    );
  }

  /// `Unknown`
  String get tab_lock_unknown {
    return Intl.message(
      'Unknown',
      name: 'tab_lock_unknown',
      desc: '',
      args: [],
    );
  }

  /// `Level. {level} to unlock`
  String levelUnlocked(Object level) {
    return Intl.message(
      'Level. $level to unlock',
      name: 'levelUnlocked',
      desc: '',
      args: [level],
    );
  }

  /// `Story Mode`
  String get story_mode {
    return Intl.message(
      'Story Mode',
      name: 'story_mode',
      desc: '',
      args: [],
    );
  }

  /// `Special Game`
  String get special_gameplay {
    return Intl.message(
      'Special Game',
      name: 'special_gameplay',
      desc: '',
      args: [],
    );
  }

  /// `Additional`
  String get there_are {
    return Intl.message(
      'Additional',
      name: 'there_are',
      desc: '',
      args: [],
    );
  }

  /// `{level} levels`
  String number_levels(Object level) {
    return Intl.message(
      '$level levels',
      name: 'number_levels',
      desc: '',
      args: [level],
    );
  }

  /// `to unlock`
  String get to_unlock {
    return Intl.message(
      'to unlock',
      name: 'to_unlock',
      desc: '',
      args: [],
    );
  }

  /// `Princess Rescue`
  String get rescue_princess {
    return Intl.message(
      'Princess Rescue',
      name: 'rescue_princess',
      desc: '',
      args: [],
    );
  }

  /// `Damsel in Distress`
  String get help_litter_sister {
    return Intl.message(
      'Damsel in Distress',
      name: 'help_litter_sister',
      desc: '',
      args: [],
    );
  }

  /// `Life Story`
  String get person_life {
    return Intl.message(
      'Life Story',
      name: 'person_life',
      desc: '',
      args: [],
    );
  }

  /// `Castle Escape`
  String get escape_from_the_castle {
    return Intl.message(
      'Castle Escape',
      name: 'escape_from_the_castle',
      desc: '',
      args: [],
    );
  }

  /// `Unlocked. Would you like to play?`
  String get is_unlocked_you_want_to_play_it {
    return Intl.message(
      'Unlocked. Would you like to play?',
      name: 'is_unlocked_you_want_to_play_it',
      desc: '',
      args: [],
    );
  }

  /// `Please clear it up.`
  String get iDontUnderstandPleaseClearIt {
    return Intl.message(
      'Please clear it up.',
      name: 'iDontUnderstandPleaseClearIt',
      desc: '',
      args: [],
    );
  }

  /// `Start {mode}`
  String startMode(Object mode) {
    return Intl.message(
      'Start $mode',
      name: 'startMode',
      desc: '',
      args: [mode],
    );
  }

  /// `After level. {level}`
  String afterLevels(Object level) {
    return Intl.message(
      'After level. $level',
      name: 'afterLevels',
      desc: '',
      args: [level],
    );
  }

  /// `Not enough coins. Play more games!`
  String get not_enough_gold {
    return Intl.message(
      'Not enough coins. Play more games!',
      name: 'not_enough_gold',
      desc: '',
      args: [],
    );
  }

  /// `Full level`
  String get fullLevel {
    return Intl.message(
      'Full level',
      name: 'fullLevel',
      desc: '',
      args: [],
    );
  }

  /// `Quiet`
  String get game_setting_quiet {
    return Intl.message(
      'Quiet',
      name: 'game_setting_quiet',
      desc: '',
      args: [],
    );
  }

  /// `Upgrade background here`
  String get petUpgradeGuideText {
    return Intl.message(
      'Upgrade background here',
      name: 'petUpgradeGuideText',
      desc: '',
      args: [],
    );
  }

  /// `Must have a pet first`
  String get petUpgradeNoComplete {
    return Intl.message(
      'Must have a pet first',
      name: 'petUpgradeNoComplete',
      desc: '',
      args: [],
    );
  }

  /// `Change pet costumes here`
  String get petClothesGuideTip {
    return Intl.message(
      'Change pet costumes here',
      name: 'petClothesGuideTip',
      desc: '',
      args: [],
    );
  }

  /// `Can you dress me up?`
  String get petSpeak1 {
    return Intl.message(
      'Can you dress me up?',
      name: 'petSpeak1',
      desc: '',
      args: [],
    );
  }

  /// `I want to look pretty!`
  String get petSpeak2 {
    return Intl.message(
      'I want to look pretty!',
      name: 'petSpeak2',
      desc: '',
      args: [],
    );
  }

  /// `You should check out my nest.`
  String get petSpeak3 {
    return Intl.message(
      'You should check out my nest.',
      name: 'petSpeak3',
      desc: '',
      args: [],
    );
  }

  /// `Am I cute and cuddly?`
  String get petSpeak4 {
    return Intl.message(
      'Am I cute and cuddly?',
      name: 'petSpeak4',
      desc: '',
      args: [],
    );
  }

  /// `{count} left for today`
  String countTimesLeftToday(Object count) {
    return Intl.message(
      '$count left for today',
      name: 'countTimesLeftToday',
      desc: '',
      args: [count],
    );
  }

  /// `Check out the duckling you saved.`
  String get goToLookNewPet {
    return Intl.message(
      'Check out the duckling you saved.',
      name: 'goToLookNewPet',
      desc: '',
      args: [],
    );
  }

  /// `Pet Level`
  String get pet_level {
    return Intl.message(
      'Pet Level',
      name: 'pet_level',
      desc: '',
      args: [],
    );
  }

  /// `Free coins`
  String get reward_of_gold {
    return Intl.message(
      'Free coins',
      name: 'reward_of_gold',
      desc: '',
      args: [],
    );
  }

  /// `Special Level`
  String get special_level {
    return Intl.message(
      'Special Level',
      name: 'special_level',
      desc: '',
      args: [],
    );
  }

  /// `Castaway Island`
  String get survivalonadesertedisland {
    return Intl.message(
      'Castaway Island',
      name: 'survivalonadesertedisland',
      desc: '',
      args: [],
    );
  }

  /// `Would you like to help the duck?`
  String get wouldYouLikeToHelpDuck {
    return Intl.message(
      'Would you like to help the duck?',
      name: 'wouldYouLikeToHelpDuck',
      desc: '',
      args: [],
    );
  }

  /// `Save my child!`
  String get saveMyChild {
    return Intl.message(
      'Save my child!',
      name: 'saveMyChild',
      desc: '',
      args: [],
    );
  }

  /// `Cleared`
  String get cleared {
    return Intl.message(
      'Cleared',
      name: 'cleared',
      desc: '',
      args: [],
    );
  }

  /// `Challenge`
  String get challenge {
    return Intl.message(
      'Challenge',
      name: 'challenge',
      desc: '',
      args: [],
    );
  }

  /// `Pet Level`
  String get petLevel {
    return Intl.message(
      'Pet Level',
      name: 'petLevel',
      desc: '',
      args: [],
    );
  }

  /// `Santa is in trouble. Help him!`
  String get santaClausIsInTroubleHelpHim {
    return Intl.message(
      'Santa is in trouble. Help him!',
      name: 'santaClausIsInTroubleHelpHim',
      desc: '',
      args: [],
    );
  }

  /// `I don't want to be a roast duck!`
  String get petSpeak5 {
    return Intl.message(
      'I don\'t want to be a roast duck!',
      name: 'petSpeak5',
      desc: '',
      args: [],
    );
  }

  /// `Now you have to guess what to draw!`
  String get nowYouNeedToGuessWhatToDraw {
    return Intl.message(
      'Now you have to guess what to draw!',
      name: 'nowYouNeedToGuessWhatToDraw',
      desc: '',
      args: [],
    );
  }

  /// `Beginner Tips`
  String get noviceTips {
    return Intl.message(
      'Beginner Tips',
      name: 'noviceTips',
      desc: '',
      args: [],
    );
  }

  /// `Draw`
  String get painting {
    return Intl.message(
      'Draw',
      name: 'painting',
      desc: '',
      args: [],
    );
  }

  /// `You have a new pet duck`
  String get yourPetDuckIsBornGoAndSee {
    return Intl.message(
      'You have a new pet duck',
      name: 'yourPetDuckIsBornGoAndSee',
      desc: '',
      args: [],
    );
  }

  /// `Unlocked`
  String get Unlocked {
    return Intl.message(
      'Unlocked',
      name: 'Unlocked',
      desc: '',
      args: [],
    );
  }

  /// `See ending`
  String get seeEnding {
    return Intl.message(
      'See ending',
      name: 'seeEnding',
      desc: '',
      args: [],
    );
  }

  /// `Play`
  String get play {
    return Intl.message(
      'Play',
      name: 'play',
      desc: '',
      args: [],
    );
  }

  /// `Time's up. Switching to new level`
  String get timeOutChangeNewLevel {
    return Intl.message(
      'Time\'s up. Switching to new level',
      name: 'timeOutChangeNewLevel',
      desc: '',
      args: [],
    );
  }

  /// `This is a timed level`
  String get thisIsALimitedTimeLevel {
    return Intl.message(
      'This is a timed level',
      name: 'thisIsALimitedTimeLevel',
      desc: '',
      args: [],
    );
  }

  /// `Would you like to see the ending?`
  String get doYouWantToCheckTheEnding {
    return Intl.message(
      'Would you like to see the ending?',
      name: 'doYouWantToCheckTheEnding',
      desc: '',
      args: [],
    );
  }

  /// `The prince and the princess live happily ever after.`
  String get princeEndTitle {
    return Intl.message(
      'The prince and the princess live happily ever after.',
      name: 'princeEndTitle',
      desc: '',
      args: [],
    );
  }

  /// `I was wondering where you are.`
  String get pet_welcome1 {
    return Intl.message(
      'I was wondering where you are.',
      name: 'pet_welcome1',
      desc: '',
      args: [],
    );
  }

  /// `How come you're gone for so long?`
  String get pet_welcome2 {
    return Intl.message(
      'How come you\'re gone for so long?',
      name: 'pet_welcome2',
      desc: '',
      args: [],
    );
  }

  /// `Welcome back! We got a lot to do.`
  String get pet_welcome3 {
    return Intl.message(
      'Welcome back! We got a lot to do.',
      name: 'pet_welcome3',
      desc: '',
      args: [],
    );
  }

  /// `Welcome back!`
  String get welcome_back {
    return Intl.message(
      'Welcome back!',
      name: 'welcome_back',
      desc: '',
      args: [],
    );
  }

  /// `Must upgrade quest to level. {level}`
  String pet_challenge_lock_tip(Object level) {
    return Intl.message(
      'Must upgrade quest to level. $level',
      name: 'pet_challenge_lock_tip',
      desc: '',
      args: [level],
    );
  }

  /// `Clear level {level} Main Quest to challenge`
  String mainSceneLevelLevelsCanBeChallenged(Object level) {
    return Intl.message(
      'Clear level $level Main Quest to challenge',
      name: 'mainSceneLevelLevelsCanBeChallenged',
      desc: '',
      args: [level],
    );
  }

  /// `Insufficient Main Quest level`
  String get mainSceneNotEnough {
    return Intl.message(
      'Insufficient Main Quest level',
      name: 'mainSceneNotEnough',
      desc: '',
      args: [],
    );
  }

  /// `Multiple answers but show only one`
  String get thereAreMultipleAnswersListOnlyOne {
    return Intl.message(
      'Multiple answers but show only one',
      name: 'thereAreMultipleAnswersListOnlyOne',
      desc: '',
      args: [],
    );
  }

  /// `Remove some of the sparkle`
  String get removeSomeOfTheSparkle {
    return Intl.message(
      'Remove some of the sparkle',
      name: 'removeSomeOfTheSparkle',
      desc: '',
      args: [],
    );
  }

  /// `Thank you for saving me!`
  String get thank_you_for_saving_me {
    return Intl.message(
      'Thank you for saving me!',
      name: 'thank_you_for_saving_me',
      desc: '',
      args: [],
    );
  }

  /// `Draw answer`
  String get drawTheAnswer {
    return Intl.message(
      'Draw answer',
      name: 'drawTheAnswer',
      desc: '',
      args: [],
    );
  }

  /// `Erase answer`
  String get eraseTheAnswer {
    return Intl.message(
      'Erase answer',
      name: 'eraseTheAnswer',
      desc: '',
      args: [],
    );
  }

  /// `Family Task`
  String get familyTasks {
    return Intl.message(
      'Family Task',
      name: 'familyTasks',
      desc: '',
      args: [],
    );
  }

  /// `Special Task`
  String get specialTask {
    return Intl.message(
      'Special Task',
      name: 'specialTask',
      desc: '',
      args: [],
    );
  }

  /// `Start`
  String get start {
    return Intl.message(
      'Start',
      name: 'start',
      desc: '',
      args: [],
    );
  }

  /// `Reward: `
  String get thisReward {
    return Intl.message(
      'Reward: ',
      name: 'thisReward',
      desc: '',
      args: [],
    );
  }

  /// `Thank you very much`
  String get thankYouVeryMuch {
    return Intl.message(
      'Thank you very much',
      name: 'thankYouVeryMuch',
      desc: '',
      args: [],
    );
  }

  /// `{taskName} completed`
  String TaskToComplete(Object taskName) {
    return Intl.message(
      '$taskName completed',
      name: 'TaskToComplete',
      desc: '',
      args: [taskName],
    );
  }

  /// `Check it out!`
  String get GoAndHaveALook {
    return Intl.message(
      'Check it out!',
      name: 'GoAndHaveALook',
      desc: '',
      args: [],
    );
  }

  /// `Clean Up`
  String get cleanUp {
    return Intl.message(
      'Clean Up',
      name: 'cleanUp',
      desc: '',
      args: [],
    );
  }

  /// `Pack Outfits`
  String get packClothes {
    return Intl.message(
      'Pack Outfits',
      name: 'packClothes',
      desc: '',
      args: [],
    );
  }

  /// `Clean Tub`
  String get cleanTheBathtub {
    return Intl.message(
      'Clean Tub',
      name: 'cleanTheBathtub',
      desc: '',
      args: [],
    );
  }

  /// `Find Outfit`
  String get findClothes {
    return Intl.message(
      'Find Outfit',
      name: 'findClothes',
      desc: '',
      args: [],
    );
  }

  /// `Clean Toilet`
  String get washTheToilet {
    return Intl.message(
      'Clean Toilet',
      name: 'washTheToilet',
      desc: '',
      args: [],
    );
  }

  /// `Buy Broom`
  String get buyBroom {
    return Intl.message(
      'Buy Broom',
      name: 'buyBroom',
      desc: '',
      args: [],
    );
  }

  /// `Teach Duckling to Learn`
  String get guideTheDucklingToLearn {
    return Intl.message(
      'Teach Duckling to Learn',
      name: 'guideTheDucklingToLearn',
      desc: '',
      args: [],
    );
  }

  /// `Teach Duckling to Exercise`
  String get guideTheDucklingExercise {
    return Intl.message(
      'Teach Duckling to Exercise',
      name: 'guideTheDucklingExercise',
      desc: '',
      args: [],
    );
  }

  /// `Host Duck Games`
  String get organizeDuckGames {
    return Intl.message(
      'Host Duck Games',
      name: 'organizeDuckGames',
      desc: '',
      args: [],
    );
  }

  /// `Throw a Duck Party`
  String get organizeADuckDinner {
    return Intl.message(
      'Throw a Duck Party',
      name: 'organizeADuckDinner',
      desc: '',
      args: [],
    );
  }

  /// `Lead a Duck Trip`
  String get organizeDuckTour {
    return Intl.message(
      'Lead a Duck Trip',
      name: 'organizeDuckTour',
      desc: '',
      args: [],
    );
  }

  /// `Baby`
  String get baby {
    return Intl.message(
      'Baby',
      name: 'baby',
      desc: '',
      args: [],
    );
  }

  /// `Kid`
  String get kid {
    return Intl.message(
      'Kid',
      name: 'kid',
      desc: '',
      args: [],
    );
  }

  /// `Apprentice`
  String get apprentice {
    return Intl.message(
      'Apprentice',
      name: 'apprentice',
      desc: '',
      args: [],
    );
  }

  /// `Juvenile`
  String get juvenile {
    return Intl.message(
      'Juvenile',
      name: 'juvenile',
      desc: '',
      args: [],
    );
  }

  /// `Youth`
  String get youth {
    return Intl.message(
      'Youth',
      name: 'youth',
      desc: '',
      args: [],
    );
  }

  /// `Expert`
  String get talent {
    return Intl.message(
      'Expert',
      name: 'talent',
      desc: '',
      args: [],
    );
  }

  /// `Bachelor`
  String get bachelor {
    return Intl.message(
      'Bachelor',
      name: 'bachelor',
      desc: '',
      args: [],
    );
  }

  /// `Master`
  String get mastersDegree {
    return Intl.message(
      'Master',
      name: 'mastersDegree',
      desc: '',
      args: [],
    );
  }

  /// `PhD`
  String get phd {
    return Intl.message(
      'PhD',
      name: 'phd',
      desc: '',
      args: [],
    );
  }

  /// `Postdoctoral`
  String get postdoc {
    return Intl.message(
      'Postdoctoral',
      name: 'postdoc',
      desc: '',
      args: [],
    );
  }

  /// `Professor`
  String get professor {
    return Intl.message(
      'Professor',
      name: 'professor',
      desc: '',
      args: [],
    );
  }

  /// `Superman`
  String get superman {
    return Intl.message(
      'Superman',
      name: 'superman',
      desc: '',
      args: [],
    );
  }

  /// `Baby Duck Rescue`
  String get rescueBabyDuck {
    return Intl.message(
      'Baby Duck Rescue',
      name: 'rescueBabyDuck',
      desc: '',
      args: [],
    );
  }

  /// `Get 1 baby duck every time you clear a level`
  String get everyTimeYouPassALevelYouCanSaveA {
    return Intl.message(
      'Get 1 baby duck every time you clear a level',
      name: 'everyTimeYouPassALevelYouCanSaveA',
      desc: '',
      args: [],
    );
  }

  /// `Duck Grade`
  String get duckGrade {
    return Intl.message(
      'Duck Grade',
      name: 'duckGrade',
      desc: '',
      args: [],
    );
  }

  /// `Answer`
  String get userAnswer {
    return Intl.message(
      'Answer',
      name: 'userAnswer',
      desc: '',
      args: [],
    );
  }

  /// `X more levels`
  String get pass_level_new_clothes_tip_before {
    return Intl.message(
      'X more levels',
      name: 'pass_level_new_clothes_tip_before',
      desc: '',
      args: [],
    );
  }

  /// `And I'll have new outfit`
  String get pass_level_new_clothes_tip_after {
    return Intl.message(
      'And I\'ll have new outfit',
      name: 'pass_level_new_clothes_tip_after',
      desc: '',
      args: [],
    );
  }

  /// `Level {level}`
  String numberPass(Object level) {
    return Intl.message(
      'Level $level',
      name: 'numberPass',
      desc: '',
      args: [level],
    );
  }

  /// `Answer`
  String get answer {
    return Intl.message(
      'Answer',
      name: 'answer',
      desc: '',
      args: [],
    );
  }

  /// `Get`
  String get get {
    return Intl.message(
      'Get',
      name: 'get',
      desc: '',
      args: [],
    );
  }

  /// `Back after upgrade`
  String get im_back_after_upgrading {
    return Intl.message(
      'Back after upgrade',
      name: 'im_back_after_upgrading',
      desc: '',
      args: [],
    );
  }

  /// `Duck is back to help you.`
  String get duck_is_back_to_help_you {
    return Intl.message(
      'Duck is back to help you.',
      name: 'duck_is_back_to_help_you',
      desc: '',
      args: [],
    );
  }

  /// `Upgrade my home for me?`
  String get help_me_upgrade_my_home {
    return Intl.message(
      'Upgrade my home for me?',
      name: 'help_me_upgrade_my_home',
      desc: '',
      args: [],
    );
  }

  /// `I'll go back when it's level {level} quest.`
  String pet_leaving_comeback(Object level) {
    return Intl.message(
      'I\'ll go back when it\'s level $level quest.',
      name: 'pet_leaving_comeback',
      desc: '',
      args: [level],
    );
  }

  /// `Answers from other players`
  String get answers_draw_by_other_users {
    return Intl.message(
      'Answers from other players',
      name: 'answers_draw_by_other_users',
      desc: '',
      args: [],
    );
  }

  /// `Buy Groceries`
  String get buyGroceries {
    return Intl.message(
      'Buy Groceries',
      name: 'buyGroceries',
      desc: '',
      args: [],
    );
  }

  /// `Cook Meal`
  String get cookAMeal {
    return Intl.message(
      'Cook Meal',
      name: 'cookAMeal',
      desc: '',
      args: [],
    );
  }

  /// `Help the child set off firecrackers!`
  String get theChildWantsToSetOffFirecrackersAndHelpHer {
    return Intl.message(
      'Help the child set off firecrackers!',
      name: 'theChildWantsToSetOffFirecrackersAndHelpHer',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'de'),
      Locale.fromSubtags(languageCode: 'es'),
      Locale.fromSubtags(languageCode: 'fr'),
      Locale.fromSubtags(languageCode: 'hi'),
      Locale.fromSubtags(languageCode: 'ja'),
      Locale.fromSubtags(languageCode: 'ko'),
      Locale.fromSubtags(languageCode: 'pt'),
      Locale.fromSubtags(languageCode: 'ru'),
      Locale.fromSubtags(languageCode: 'th'),
      Locale.fromSubtags(languageCode: 'tr'),
      Locale.fromSubtags(languageCode: 'vi'),
      Locale.fromSubtags(languageCode: 'zh'),
      Locale.fromSubtags(languageCode: 'zh', countryCode: 'HK'),
      Locale.fromSubtags(languageCode: 'zh', countryCode: 'MO'),
      Locale.fromSubtags(languageCode: 'zh', countryCode: 'TW'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    if (locale != null) {
      for (var supportedLocale in supportedLocales) {
        if (supportedLocale.languageCode == locale.languageCode) {
          return true;
        }
      }
    }
    return false;
  }
}