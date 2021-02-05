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

  /// `Not Now`
  String get dialog_permission_not_now {
    return Intl.message(
      'Not Now',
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

  /// `This feature requires {permission_name} access`
  String dialog_permission_title(Object permission_name) {
    return Intl.message(
      'This feature requires $permission_name access',
      name: 'dialog_permission_title',
      desc: '',
      args: [permission_name],
    );
  }

  /// `in phone settings,tap "{app_name}" and turn on {permission_name}`
  String dialog_permission_content(Object app_name, Object permission_name) {
    return Intl.message(
      'in phone settings,tap "$app_name" and turn on $permission_name',
      name: 'dialog_permission_content',
      desc: '',
      args: [app_name, permission_name],
    );
  }

  /// `photos`
  String get permission_photos {
    return Intl.message(
      'photos',
      name: 'permission_photos',
      desc: '',
      args: [],
    );
  }

  /// `storage`
  String get permission_storage {
    return Intl.message(
      'storage',
      name: 'permission_storage',
      desc: '',
      args: [],
    );
  }

  /// `camera`
  String get permission_camera {
    return Intl.message(
      'camera',
      name: 'permission_camera',
      desc: '',
      args: [],
    );
  }

  /// `loading...`
  String get loading {
    return Intl.message(
      'loading...',
      name: 'loading',
      desc: '',
      args: [],
    );
  }

  /// `Successfully saved!`
  String get successfully {
    return Intl.message(
      'Successfully saved!',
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

  /// `Others`
  String get others {
    return Intl.message(
      'Others',
      name: 'others',
      desc: '',
      args: [],
    );
  }

  /// `Please again to exit the applicaion`
  String get double_pop_tip {
    return Intl.message(
      'Please again to exit the applicaion',
      name: 'double_pop_tip',
      desc: '',
      args: [],
    );
  }

  /// `Restore purchase success`
  String get restore_success {
    return Intl.message(
      'Restore purchase success',
      name: 'restore_success',
      desc: '',
      args: [],
    );
  }

  /// `No new purchase is found`
  String get restore_error {
    return Intl.message(
      'No new purchase is found',
      name: 'restore_error',
      desc: '',
      args: [],
    );
  }

  /// `Can't connect to iTunes Store`
  String get connect_store_error_ios {
    return Intl.message(
      'Can\'t connect to iTunes Store',
      name: 'connect_store_error_ios',
      desc: '',
      args: [],
    );
  }

  /// `Can't connect to Google Play Store`
  String get connect_store_error_android {
    return Intl.message(
      'Can\'t connect to Google Play Store',
      name: 'connect_store_error_android',
      desc: '',
      args: [],
    );
  }

  /// `The query failed, please log in to the iTunes Store first.`
  String get query_store_error_ios {
    return Intl.message(
      'The query failed, please log in to the iTunes Store first.',
      name: 'query_store_error_ios',
      desc: '',
      args: [],
    );
  }

  /// `The query failed, please log in to the Google Play Store first.`
  String get query_store_error_android {
    return Intl.message(
      'The query failed, please log in to the Google Play Store first.',
      name: 'query_store_error_android',
      desc: '',
      args: [],
    );
  }

  /// `Already owned`
  String get already_owned {
    return Intl.message(
      'Already owned',
      name: 'already_owned',
      desc: '',
      args: [],
    );
  }

  /// `Network Unavailable`
  String get network_error {
    return Intl.message(
      'Network Unavailable',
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

  /// `1 YEARS {price}`
  String vip_year(Object price) {
    return Intl.message(
      '1 YEARS $price',
      name: 'vip_year',
      desc: '',
      args: [price],
    );
  }

  /// `3 days free, then 1 years {price}`
  String vip_year_desc(Object price) {
    return Intl.message(
      '3 days free, then 1 years $price',
      name: 'vip_year_desc',
      desc: '',
      args: [price],
    );
  }

  /// `1 MONTH {price}`
  String vip_month(Object price) {
    return Intl.message(
      '1 MONTH $price',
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

  /// `1 WEEK {price}`
  String vip_week(Object price) {
    return Intl.message(
      '1 WEEK $price',
      name: 'vip_week',
      desc: '',
      args: [price],
    );
  }

  /// `3 days free, then {price} per week`
  String vip_week_desc(Object price) {
    return Intl.message(
      '3 days free, then $price per week',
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

  /// `You have become a VIP user.`
  String get vip_user_tip {
    return Intl.message(
      'You have become a VIP user.',
      name: 'vip_user_tip',
      desc: '',
      args: [],
    );
  }

  /// `Restore purchase`
  String get restore_purchase {
    return Intl.message(
      'Restore purchase',
      name: 'restore_purchase',
      desc: '',
      args: [],
    );
  }

  /// `* Subscribed user has unlimited access to the services. \n* Payment will be charged to iTunes Account at purchaseconfirmation. \n* Subscription automatically renews within 24-hours prior to theend of the current subscription period. \n* you can manage and cancel subscriptions at the app store account settings \n* Subscription may be managed and auto-renewal may be turnedoff by going to the User's Account Settings after purchased. \n* Any unused portion of a free trial period, if offered, will be forfeited when user purchases a subscription to that publication,where applicable.`
  String get shop_tip_ios {
    return Intl.message(
      '* Subscribed user has unlimited access to the services. \n* Payment will be charged to iTunes Account at purchaseconfirmation. \n* Subscription automatically renews within 24-hours prior to theend of the current subscription period. \n* you can manage and cancel subscriptions at the app store account settings \n* Subscription may be managed and auto-renewal may be turnedoff by going to the User\'s Account Settings after purchased. \n* Any unused portion of a free trial period, if offered, will be forfeited when user purchases a subscription to that publication,where applicable.',
      name: 'shop_tip_ios',
      desc: '',
      args: [],
    );
  }

  /// `* Subscribed user has unlimited access to the services. \n* Payment will be charged to Google Play Account at purchaseconfirmation. \n* Subscription automatically renews within 24-hours prior to theend of the current subscription period. \n* you can manage and cancel subscriptions at the Google Play account settings \n* Subscription may be managed and auto-renewal may be turnedoff by going to the User's Account Settings after purchased. \n* Any unused portion of a free trial period, if offered, will be forfeited when user purchases a subscription to that publication,where applicable.`
  String get shop_tip_android {
    return Intl.message(
      '* Subscribed user has unlimited access to the services. \n* Payment will be charged to Google Play Account at purchaseconfirmation. \n* Subscription automatically renews within 24-hours prior to theend of the current subscription period. \n* you can manage and cancel subscriptions at the Google Play account settings \n* Subscription may be managed and auto-renewal may be turnedoff by going to the User\'s Account Settings after purchased. \n* Any unused portion of a free trial period, if offered, will be forfeited when user purchases a subscription to that publication,where applicable.',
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

  /// `3 days free, then {price}/year,you may\nunsubscribe at anytime.`
  String lock_tip(Object price) {
    return Intl.message(
      '3 days free, then $price/year,you may\nunsubscribe at anytime.',
      name: 'lock_tip',
      desc: '',
      args: [price],
    );
  }

  /// `Ad is not available, please try again after checking the network`
  String get no_ad_tip {
    return Intl.message(
      'Ad is not available, please try again after checking the network',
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

  /// `ad not ready`
  String get ad_not_ready {
    return Intl.message(
      'ad not ready',
      name: 'ad_not_ready',
      desc: '',
      args: [],
    );
  }

  /// `You are not currently eligible to unlock`
  String get no_lock_eligible {
    return Intl.message(
      'You are not currently eligible to unlock',
      name: 'no_lock_eligible',
      desc: '',
      args: [],
    );
  }

  /// `Remove Ads Discount`
  String get Remove_Ads_Discount {
    return Intl.message(
      'Remove Ads Discount',
      name: 'Remove_Ads_Discount',
      desc: '',
      args: [],
    );
  }

  /// `NEXT`
  String get next {
    return Intl.message(
      'NEXT',
      name: 'next',
      desc: '',
      args: [],
    );
  }

  /// `Success`
  String get Success {
    return Intl.message(
      'Success',
      name: 'Success',
      desc: '',
      args: [],
    );
  }

  /// `OK`
  String get OK {
    return Intl.message(
      'OK',
      name: 'OK',
      desc: '',
      args: [],
    );
  }

  /// `UPGRADE`
  String get upgrade {
    return Intl.message(
      'UPGRADE',
      name: 'upgrade',
      desc: '',
      args: [],
    );
  }

  /// `VIP`
  String get vip {
    return Intl.message(
      'VIP',
      name: 'vip',
      desc: '',
      args: [],
    );
  }

  /// `REMOVE ADS`
  String get remove_ads {
    return Intl.message(
      'REMOVE ADS',
      name: 'remove_ads',
      desc: '',
      args: [],
    );
  }

  /// `SET UP`
  String get setting_set_up {
    return Intl.message(
      'SET UP',
      name: 'setting_set_up',
      desc: '',
      args: [],
    );
  }

  /// `LEVEL {level}`
  String game_level(Object level) {
    return Intl.message(
      'LEVEL $level',
      name: 'game_level',
      desc: '',
      args: [level],
    );
  }

  /// `CLEAR`
  String get game_clear {
    return Intl.message(
      'CLEAR',
      name: 'game_clear',
      desc: '',
      args: [],
    );
  }

  /// `HINT`
  String get game_hint {
    return Intl.message(
      'HINT',
      name: 'game_hint',
      desc: '',
      args: [],
    );
  }

  /// `You open world with brain-hole`
  String get splash_bottom_text {
    return Intl.message(
      'You open world with brain-hole',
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

  /// `Draw the missing (marked red) part to pass!`
  String get justDrawMissing {
    return Intl.message(
      'Draw the missing (marked red) part to pass!',
      name: 'justDrawMissing',
      desc: '',
      args: [],
    );
  }

  /// `INVITATION LETTER`
  String get invitationLetter {
    return Intl.message(
      'INVITATION LETTER',
      name: 'invitationLetter',
      desc: '',
      args: [],
    );
  }

  /// `if you like our app,please take a \nmoment to rate it.`
  String get rating_dialog_text {
    return Intl.message(
      'if you like our app,please take a \nmoment to rate it.',
      name: 'rating_dialog_text',
      desc: '',
      args: [],
    );
  }

  /// `GO NOW`
  String get ratingGoNow {
    return Intl.message(
      'GO NOW',
      name: 'ratingGoNow',
      desc: '',
      args: [],
    );
  }

  /// `All passed`
  String get passAll {
    return Intl.message(
      'All passed',
      name: 'passAll',
      desc: '',
      args: [],
    );
  }

  /// `“More exciting is being\n developed, so stay tuned”`
  String get game_complete_stay_tuned {
    return Intl.message(
      '“More exciting is being\n developed, so stay tuned”',
      name: 'game_complete_stay_tuned',
      desc: '',
      args: [],
    );
  }

  /// `BACK HOME`
  String get backHome {
    return Intl.message(
      'BACK HOME',
      name: 'backHome',
      desc: '',
      args: [],
    );
  }

  /// `START AGAIN`
  String get startAgain {
    return Intl.message(
      'START AGAIN',
      name: 'startAgain',
      desc: '',
      args: [],
    );
  }

  /// `no more tips!`
  String get noMoreTips {
    return Intl.message(
      'no more tips!',
      name: 'noMoreTips',
      desc: '',
      args: [],
    );
  }

  /// `STORE`
  String get store {
    return Intl.message(
      'STORE',
      name: 'store',
      desc: '',
      args: [],
    );
  }

  /// `BUY`
  String get buy {
    return Intl.message(
      'BUY',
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

  /// `Wrong answer!`
  String get wrongAnswer {
    return Intl.message(
      'Wrong answer!',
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

  /// `It takes {count} props to skip\nthe level`
  String Takes1PropsToSkipLevel(Object count) {
    return Intl.message(
      'It takes $count props to skip\nthe level',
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

  /// `I CAN!`
  String get iCan {
    return Intl.message(
      'I CAN!',
      name: 'iCan',
      desc: '',
      args: [],
    );
  }

  /// `GO`
  String get go {
    return Intl.message(
      'GO',
      name: 'go',
      desc: '',
      args: [],
    );
  }

  /// `PROMPT`
  String get prompt {
    return Intl.message(
      'PROMPT',
      name: 'prompt',
      desc: '',
      args: [],
    );
  }

  /// `Please wait...`
  String get pleaseWait {
    return Intl.message(
      'Please wait...',
      name: 'pleaseWait',
      desc: '',
      args: [],
    );
  }

  /// `Go Play`
  String get goPlay {
    return Intl.message(
      'Go Play',
      name: 'goPlay',
      desc: '',
      args: [],
    );
  }

  /// `Return`
  String get reward_dialog_return {
    return Intl.message(
      'Return',
      name: 'reward_dialog_return',
      desc: '',
      args: [],
    );
  }

  /// `BINGO!`
  String get bingo {
    return Intl.message(
      'BINGO!',
      name: 'bingo',
      desc: '',
      args: [],
    );
  }

  /// `Under development…`
  String get underDevelopment {
    return Intl.message(
      'Under development…',
      name: 'underDevelopment',
      desc: '',
      args: [],
    );
  }

  /// `Sign in`
  String get signIn {
    return Intl.message(
      'Sign in',
      name: 'signIn',
      desc: '',
      args: [],
    );
  }

  /// `{index} DAY`
  String signInIndexDay(Object index) {
    return Intl.message(
      '$index DAY',
      name: 'signInIndexDay',
      desc: '',
      args: [index],
    );
  }

  /// `open`
  String get open {
    return Intl.message(
      'open',
      name: 'open',
      desc: '',
      args: [],
    );
  }

  /// `Which of the following functions do you want?`
  String get whichOfTheFollowingFunctionsDoYouWant {
    return Intl.message(
      'Which of the following functions do you want?',
      name: 'whichOfTheFollowingFunctionsDoYouWant',
      desc: '',
      args: [],
    );
  }

  /// `Multiplayer mode`
  String get multiplayerMode {
    return Intl.message(
      'Multiplayer mode',
      name: 'multiplayerMode',
      desc: '',
      args: [],
    );
  }

  /// `Story mode`
  String get storyMode {
    return Intl.message(
      'Story mode',
      name: 'storyMode',
      desc: '',
      args: [],
    );
  }

  /// `Need both`
  String get needBoth {
    return Intl.message(
      'Need both',
      name: 'needBoth',
      desc: '',
      args: [],
    );
  }

  /// `I have passed, can you pass?`
  String get iHavePassedTheLevelSeeWhoIsSmarter {
    return Intl.message(
      'I have passed, can you pass?',
      name: 'iHavePassedTheLevelSeeWhoIsSmarter',
      desc: '',
      args: [],
    );
  }

  /// `draw`
  String get draw {
    return Intl.message(
      'draw',
      name: 'draw',
      desc: '',
      args: [],
    );
  }

  /// `receive`
  String get receive {
    return Intl.message(
      'receive',
      name: 'receive',
      desc: '',
      args: [],
    );
  }

  /// `The answer is wrong, I guess it is `
  String get titleGuessIs {
    return Intl.message(
      'The answer is wrong, I guess it is ',
      name: 'titleGuessIs',
      desc: '',
      args: [],
    );
  }

  /// `You beat {label} of users!`
  String youBeatLabelOfPeople(Object label) {
    return Intl.message(
      'You beat $label of users!',
      name: 'youBeatLabelOfPeople',
      desc: '',
      args: [label],
    );
  }

  /// `Draw `
  String get drawIt {
    return Intl.message(
      'Draw ',
      name: 'drawIt',
      desc: '',
      args: [],
    );
  }

  /// `Missing `
  String get deficiency {
    return Intl.message(
      'Missing ',
      name: 'deficiency',
      desc: '',
      args: [],
    );
  }

  /// `Partial can pass`
  String get canPassABarrier {
    return Intl.message(
      'Partial can pass',
      name: 'canPassABarrier',
      desc: '',
      args: [],
    );
  }

  /// `Maybe a little bit`
  String get PoorLittle {
    return Intl.message(
      'Maybe a little bit',
      name: 'PoorLittle',
      desc: '',
      args: [],
    );
  }

  /// `May be close`
  String get almostRight {
    return Intl.message(
      'May be close',
      name: 'almostRight',
      desc: '',
      args: [],
    );
  }

  /// `Maybe you are getting further and further away from the answer`
  String get furtherAwayFromTheAnswer {
    return Intl.message(
      'Maybe you are getting further and further away from the answer',
      name: 'furtherAwayFromTheAnswer',
      desc: '',
      args: [],
    );
  }

  /// `May be wrong`
  String get HowIsThatPossible {
    return Intl.message(
      'May be wrong',
      name: 'HowIsThatPossible',
      desc: '',
      args: [],
    );
  }

  /// `Let them together`
  String get letThemTogether {
    return Intl.message(
      'Let them together',
      name: 'letThemTogether',
      desc: '',
      args: [],
    );
  }

  /// `Draw the suspect`
  String get drawTheSuspect {
    return Intl.message(
      'Draw the suspect',
      name: 'drawTheSuspect',
      desc: '',
      args: [],
    );
  }

  /// `Help people tattoo`
  String get helpPeopleTattoo {
    return Intl.message(
      'Help people tattoo',
      name: 'helpPeopleTattoo',
      desc: '',
      args: [],
    );
  }

  /// `Vibration`
  String get setting_vibration {
    return Intl.message(
      'Vibration',
      name: 'setting_vibration',
      desc: '',
      args: [],
    );
  }

  /// `Thank you for your choice, we have received your suggestion`
  String get thanksAdvice {
    return Intl.message(
      'Thank you for your choice, we have received your suggestion',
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

  /// `Answer restricted area`
  String get area_limit {
    return Intl.message(
      'Answer restricted area',
      name: 'area_limit',
      desc: '',
      args: [],
    );
  }

  /// `The answer does not limit the area`
  String get area_not_limit {
    return Intl.message(
      'The answer does not limit the area',
      name: 'area_not_limit',
      desc: '',
      args: [],
    );
  }

  /// `Main line`
  String get mainLine {
    return Intl.message(
      'Main line',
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

  /// `level`
  String get level {
    return Intl.message(
      'level',
      name: 'level',
      desc: '',
      args: [],
    );
  }

  /// `story`
  String get story {
    return Intl.message(
      'story',
      name: 'story',
      desc: '',
      args: [],
    );
  }

  /// `To be continued…`
  String get toBeContinued {
    return Intl.message(
      'To be continued…',
      name: 'toBeContinued',
      desc: '',
      args: [],
    );
  }

  /// `we need to do a sequel?`
  String get doYouLikeStoriesLikeThisWeNeedToDo {
    return Intl.message(
      'we need to do a sequel?',
      name: 'doYouLikeStoriesLikeThisWeNeedToDo',
      desc: '',
      args: [],
    );
  }

  /// `Very necessary`
  String get veryNecessary {
    return Intl.message(
      'Very necessary',
      name: 'veryNecessary',
      desc: '',
      args: [],
    );
  }

  /// `Need`
  String get need {
    return Intl.message(
      'Need',
      name: 'need',
      desc: '',
      args: [],
    );
  }

  /// `Neither`
  String get neither {
    return Intl.message(
      'Neither',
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

  /// `Whether to open the story mode?`
  String get whetherToOpenTheStoryMode {
    return Intl.message(
      'Whether to open the story mode?',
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

  /// `Continue game`
  String get continueToPlay {
    return Intl.message(
      'Continue game',
      name: 'continueToPlay',
      desc: '',
      args: [],
    );
  }

  /// `Exit game`
  String get exitGame {
    return Intl.message(
      'Exit game',
      name: 'exitGame',
      desc: '',
      args: [],
    );
  }

  /// `Cartoons`
  String get cartoon {
    return Intl.message(
      'Cartoons',
      name: 'cartoon',
      desc: '',
      args: [],
    );
  }

  /// `Sometimes I'm right and sometimes I'm wrong`
  String get sometimesImRightAndSometimesImWrong {
    return Intl.message(
      'Sometimes I\'m right and sometimes I\'m wrong',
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

  /// `next`
  String get next_2 {
    return Intl.message(
      'next',
      name: 'next_2',
      desc: '',
      args: [],
    );
  }

  /// `done`
  String get done {
    return Intl.message(
      'done',
      name: 'done',
      desc: '',
      args: [],
    );
  }

  /// `arrest`
  String get arrest {
    return Intl.message(
      'arrest',
      name: 'arrest',
      desc: '',
      args: [],
    );
  }

  /// `GUILTY`
  String get guilty {
    return Intl.message(
      'GUILTY',
      name: 'guilty',
      desc: '',
      args: [],
    );
  }

  /// `Got the wrong man!`
  String get got_the_wrong_man {
    return Intl.message(
      'Got the wrong man!',
      name: 'got_the_wrong_man',
      desc: '',
      args: [],
    );
  }

  /// `TRY AGAIN`
  String get try_again {
    return Intl.message(
      'TRY AGAIN',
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

  /// `Next case`
  String get next_case {
    return Intl.message(
      'Next case',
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

  /// `Detective`
  String get detective {
    return Intl.message(
      'Detective',
      name: 'detective',
      desc: '',
      args: [],
    );
  }

  /// `TASK`
  String get task {
    return Intl.message(
      'TASK',
      name: 'task',
      desc: '',
      args: [],
    );
  }

  /// `NO TASK`
  String get no_task {
    return Intl.message(
      'NO TASK',
      name: 'no_task',
      desc: '',
      args: [],
    );
  }

  /// `More exciting is being developed, so stay tuned`
  String get no_task_desc {
    return Intl.message(
      'More exciting is being developed, so stay tuned',
      name: 'no_task_desc',
      desc: '',
      args: [],
    );
  }

  /// `Who did it?`
  String get who_did_it {
    return Intl.message(
      'Who did it?',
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

  /// `He is wearing a striped T-shirt (a striped T-shirt is drawn below)`
  String get detective_desc_1_1 {
    return Intl.message(
      'He is wearing a striped T-shirt (a striped T-shirt is drawn below)',
      name: 'detective_desc_1_1',
      desc: '',
      args: [],
    );
  }

  /// `He still wears blue glasses! (Draw glasses below)`
  String get detective_desc_1_2 {
    return Intl.message(
      'He still wears blue glasses! (Draw glasses below)',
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

  /// `He looks very tall`
  String get detective_desc_2_1 {
    return Intl.message(
      'He looks very tall',
      name: 'detective_desc_2_1',
      desc: '',
      args: [],
    );
  }

  /// `And a moxi dry blonde hair`
  String get detective_desc_2_2 {
    return Intl.message(
      'And a moxi dry blonde hair',
      name: 'detective_desc_2_2',
      desc: '',
      args: [],
    );
  }

  /// `Wearing a black jacket`
  String get detective_desc_2_3 {
    return Intl.message(
      'Wearing a black jacket',
      name: 'detective_desc_2_3',
      desc: '',
      args: [],
    );
  }

  /// `Antique Liar`
  String get detective_title_3 {
    return Intl.message(
      'Antique Liar',
      name: 'detective_title_3',
      desc: '',
      args: [],
    );
  }

  /// `That person has very dark skin`
  String get detective_desc_3_1 {
    return Intl.message(
      'That person has very dark skin',
      name: 'detective_desc_3_1',
      desc: '',
      args: [],
    );
  }

  /// `That man is still wearing a brown hat`
  String get detective_desc_3_2 {
    return Intl.message(
      'That man is still wearing a brown hat',
      name: 'detective_desc_3_2',
      desc: '',
      args: [],
    );
  }

  /// `Cruel Pretender`
  String get detective_title_4 {
    return Intl.message(
      'Cruel Pretender',
      name: 'detective_title_4',
      desc: '',
      args: [],
    );
  }

  /// `The pretender wore a bow tie`
  String get detective_desc_4_1 {
    return Intl.message(
      'The pretender wore a bow tie',
      name: 'detective_desc_4_1',
      desc: '',
      args: [],
    );
  }

  /// `Wearing brown leather shoes`
  String get detective_desc_4_2 {
    return Intl.message(
      'Wearing brown leather shoes',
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

  /// `Sexy Scammer`
  String get detective_title_5 {
    return Intl.message(
      'Sexy Scammer',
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

  /// `She still wears yellow glasses`
  String get detective_desc_5_2 {
    return Intl.message(
      'She still wears yellow glasses',
      name: 'detective_desc_5_2',
      desc: '',
      args: [],
    );
  }

  /// `Wearing a short black skirt`
  String get detective_desc_5_3 {
    return Intl.message(
      'Wearing a short black skirt',
      name: 'detective_desc_5_3',
      desc: '',
      args: [],
    );
  }

  /// `Toy thief case`
  String get detective_title_6 {
    return Intl.message(
      'Toy thief case',
      name: 'detective_title_6',
      desc: '',
      args: [],
    );
  }

  /// `Robbers are wearing striped clothes`
  String get detective_desc_6_1 {
    return Intl.message(
      'Robbers are wearing striped clothes',
      name: 'detective_desc_6_1',
      desc: '',
      args: [],
    );
  }

  /// `Robbers are wearing scarves`
  String get detective_desc_6_2 {
    return Intl.message(
      'Robbers are wearing scarves',
      name: 'detective_desc_6_2',
      desc: '',
      args: [],
    );
  }

  /// `I am shorter`
  String get detective_desc_6_3 {
    return Intl.message(
      'I am shorter',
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

  /// `The robber swims across the river`
  String get detective_desc_7_1 {
    return Intl.message(
      'The robber swims across the river',
      name: 'detective_desc_7_1',
      desc: '',
      args: [],
    );
  }

  /// `The robber is wearing a brown coat`
  String get detective_desc_7_2 {
    return Intl.message(
      'The robber is wearing a brown coat',
      name: 'detective_desc_7_2',
      desc: '',
      args: [],
    );
  }

  /// `And with a long eight-character Hu`
  String get detective_desc_7_3 {
    return Intl.message(
      'And with a long eight-character Hu',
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

  /// `I think that person may be wearing a blue or green shirt`
  String get detective_desc_8_1 {
    return Intl.message(
      'I think that person may be wearing a blue or green shirt',
      name: 'detective_desc_8_1',
      desc: '',
      args: [],
    );
  }

  /// `Freckles on the face`
  String get detective_desc_8_2 {
    return Intl.message(
      'Freckles on the face',
      name: 'detective_desc_8_2',
      desc: '',
      args: [],
    );
  }

  /// `Wearing a pair of glasses`
  String get detective_desc_8_3 {
    return Intl.message(
      'Wearing a pair of glasses',
      name: 'detective_desc_8_3',
      desc: '',
      args: [],
    );
  }

  /// `Virtuous villain`
  String get detective_title_9 {
    return Intl.message(
      'Virtuous villain',
      name: 'detective_title_9',
      desc: '',
      args: [],
    );
  }

  /// `The villain covered his neck`
  String get detective_desc_9_1 {
    return Intl.message(
      'The villain covered his neck',
      name: 'detective_desc_9_1',
      desc: '',
      args: [],
    );
  }

  /// `The skin is black`
  String get detective_desc_9_2 {
    return Intl.message(
      'The skin is black',
      name: 'detective_desc_9_2',
      desc: '',
      args: [],
    );
  }

  /// `There seems to be something in the ears`
  String get detective_desc_9_3 {
    return Intl.message(
      'There seems to be something in the ears',
      name: 'detective_desc_9_3',
      desc: '',
      args: [],
    );
  }

  /// `Shrunken Corpse`
  String get detective_title_10 {
    return Intl.message(
      'Shrunken Corpse',
      name: 'detective_title_10',
      desc: '',
      args: [],
    );
  }

  /// `That person is wearing black clothes`
  String get detective_desc_10_1 {
    return Intl.message(
      'That person is wearing black clothes',
      name: 'detective_desc_10_1',
      desc: '',
      args: [],
    );
  }

  /// `A short hair`
  String get detective_desc_10_2 {
    return Intl.message(
      'A short hair',
      name: 'detective_desc_10_2',
      desc: '',
      args: [],
    );
  }

  /// `Teeth are very special`
  String get detective_desc_10_3 {
    return Intl.message(
      'Teeth are very special',
      name: 'detective_desc_10_3',
      desc: '',
      args: [],
    );
  }

  /// `Cruel passerby`
  String get detective_title_11 {
    return Intl.message(
      'Cruel passerby',
      name: 'detective_title_11',
      desc: '',
      args: [],
    );
  }

  /// `The man is wearing a western hat`
  String get detective_desc_11_1 {
    return Intl.message(
      'The man is wearing a western hat',
      name: 'detective_desc_11_1',
      desc: '',
      args: [],
    );
  }

  /// `Wearing blue clothes`
  String get detective_desc_11_2 {
    return Intl.message(
      'Wearing blue clothes',
      name: 'detective_desc_11_2',
      desc: '',
      args: [],
    );
  }

  /// `Wear a yellow scarf`
  String get detective_desc_11_3 {
    return Intl.message(
      'Wear a yellow scarf',
      name: 'detective_desc_11_3',
      desc: '',
      args: [],
    );
  }

  /// `Bank Shootout`
  String get detective_title_12 {
    return Intl.message(
      'Bank Shootout',
      name: 'detective_title_12',
      desc: '',
      args: [],
    );
  }

  /// `The criminal has a goatee`
  String get detective_desc_12_1 {
    return Intl.message(
      'The criminal has a goatee',
      name: 'detective_desc_12_1',
      desc: '',
      args: [],
    );
  }

  /// `Wear a brown jacket`
  String get detective_desc_12_2 {
    return Intl.message(
      'Wear a brown jacket',
      name: 'detective_desc_12_2',
      desc: '',
      args: [],
    );
  }

  /// `It looks very gentle`
  String get detective_desc_12_3 {
    return Intl.message(
      'It looks very gentle',
      name: 'detective_desc_12_3',
      desc: '',
      args: [],
    );
  }

  /// `Charming Gangster`
  String get detective_title_13 {
    return Intl.message(
      'Charming Gangster',
      name: 'detective_title_13',
      desc: '',
      args: [],
    );
  }

  /// `The gangster has long hair tied up`
  String get detective_desc_13_1 {
    return Intl.message(
      'The gangster has long hair tied up',
      name: 'detective_desc_13_1',
      desc: '',
      args: [],
    );
  }

  /// `Wear a beautiful short skirt`
  String get detective_desc_13_2 {
    return Intl.message(
      'Wear a beautiful short skirt',
      name: 'detective_desc_13_2',
      desc: '',
      args: [],
    );
  }

  /// `Wearing high heels`
  String get detective_desc_13_3 {
    return Intl.message(
      'Wearing high heels',
      name: 'detective_desc_13_3',
      desc: '',
      args: [],
    );
  }

  /// `Movie Theater Fight`
  String get detective_title_14 {
    return Intl.message(
      'Movie Theater Fight',
      name: 'detective_title_14',
      desc: '',
      args: [],
    );
  }

  /// `The attacker is wearing a casual hat`
  String get detective_desc_14_1 {
    return Intl.message(
      'The attacker is wearing a casual hat',
      name: 'detective_desc_14_1',
      desc: '',
      args: [],
    );
  }

  /// `Looks fierce`
  String get detective_desc_14_2 {
    return Intl.message(
      'Looks fierce',
      name: 'detective_desc_14_2',
      desc: '',
      args: [],
    );
  }

  /// `A green suit`
  String get detective_desc_14_3 {
    return Intl.message(
      'A green suit',
      name: 'detective_desc_14_3',
      desc: '',
      args: [],
    );
  }

  /// `Cunning clerk`
  String get detective_title_15 {
    return Intl.message(
      'Cunning clerk',
      name: 'detective_title_15',
      desc: '',
      args: [],
    );
  }

  /// `The criminal is wearing a green dress`
  String get detective_desc_15_1 {
    return Intl.message(
      'The criminal is wearing a green dress',
      name: 'detective_desc_15_1',
      desc: '',
      args: [],
    );
  }

  /// `Can't see the criminal's face`
  String get detective_desc_15_2 {
    return Intl.message(
      'Can\'t see the criminal\'s face',
      name: 'detective_desc_15_2',
      desc: '',
      args: [],
    );
  }

  /// `Wearing square glasses`
  String get detective_desc_15_3 {
    return Intl.message(
      'Wearing square glasses',
      name: 'detective_desc_15_3',
      desc: '',
      args: [],
    );
  }

  /// `Stolen Silk Scarf`
  String get detective_title_16 {
    return Intl.message(
      'Stolen Silk Scarf',
      name: 'detective_title_16',
      desc: '',
      args: [],
    );
  }

  /// `The robber is wearing a silk scarf`
  String get detective_desc_16_1 {
    return Intl.message(
      'The robber is wearing a silk scarf',
      name: 'detective_desc_16_1',
      desc: '',
      args: [],
    );
  }

  /// `Wearing red clothes`
  String get detective_desc_16_2 {
    return Intl.message(
      'Wearing red clothes',
      name: 'detective_desc_16_2',
      desc: '',
      args: [],
    );
  }

  /// `Cruel Neighbor`
  String get detective_title_17 {
    return Intl.message(
      'Cruel Neighbor',
      name: 'detective_title_17',
      desc: '',
      args: [],
    );
  }

  /// `That person is wearing summer dress with suspenders`
  String get detective_desc_17_1 {
    return Intl.message(
      'That person is wearing summer dress with suspenders',
      name: 'detective_desc_17_1',
      desc: '',
      args: [],
    );
  }

  /// `Smile leaking from the corner of the mouth`
  String get detective_desc_17_2 {
    return Intl.message(
      'Smile leaking from the corner of the mouth',
      name: 'detective_desc_17_2',
      desc: '',
      args: [],
    );
  }

  /// `Wearing a beautiful bow hat`
  String get detective_desc_17_3 {
    return Intl.message(
      'Wearing a beautiful bow hat',
      name: 'detective_desc_17_3',
      desc: '',
      args: [],
    );
  }

  /// `Bomb Lovers`
  String get detective_title_18 {
    return Intl.message(
      'Bomb Lovers',
      name: 'detective_title_18',
      desc: '',
      args: [],
    );
  }

  /// `That madman is wearing a striped shirt`
  String get detective_desc_18_1 {
    return Intl.message(
      'That madman is wearing a striped shirt',
      name: 'detective_desc_18_1',
      desc: '',
      args: [],
    );
  }

  /// `Wearing a mask`
  String get detective_desc_18_2 {
    return Intl.message(
      'Wearing a mask',
      name: 'detective_desc_18_2',
      desc: '',
      args: [],
    );
  }

  /// `A thick explosive head`
  String get detective_desc_18_3 {
    return Intl.message(
      'A thick explosive head',
      name: 'detective_desc_18_3',
      desc: '',
      args: [],
    );
  }

  /// `Nervous Criminal`
  String get detective_title_19 {
    return Intl.message(
      'Nervous Criminal',
      name: 'detective_title_19',
      desc: '',
      args: [],
    );
  }

  /// `The criminal does not look very happy`
  String get detective_desc_19_1 {
    return Intl.message(
      'The criminal does not look very happy',
      name: 'detective_desc_19_1',
      desc: '',
      args: [],
    );
  }

  /// `Distribution in one head`
  String get detective_desc_19_2 {
    return Intl.message(
      'Distribution in one head',
      name: 'detective_desc_19_2',
      desc: '',
      args: [],
    );
  }

  /// `Wear a lightweight sweater`
  String get detective_desc_19_3 {
    return Intl.message(
      'Wear a lightweight sweater',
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

  /// `The murderer is wearing a gray or green sweater`
  String get detective_desc_20_1 {
    return Intl.message(
      'The murderer is wearing a gray or green sweater',
      name: 'detective_desc_20_1',
      desc: '',
      args: [],
    );
  }

  /// `He has a lot of hair`
  String get detective_desc_20_2 {
    return Intl.message(
      'He has a lot of hair',
      name: 'detective_desc_20_2',
      desc: '',
      args: [],
    );
  }

  /// `The skin is very dark and dark`
  String get detective_desc_20_3 {
    return Intl.message(
      'The skin is very dark and dark',
      name: 'detective_desc_20_3',
      desc: '',
      args: [],
    );
  }

  /// `Please unlock the last item first`
  String get pleaseUnlockThePreviousItemFirst {
    return Intl.message(
      'Please unlock the last item first',
      name: 'pleaseUnlockThePreviousItemFirst',
      desc: '',
      args: [],
    );
  }

  /// `Equipment`
  String get equipment {
    return Intl.message(
      'Equipment',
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

  /// `Every time you pass a level, you will get 5 golds`
  String get everyTimeYouPassALevelYouWillGet5 {
    return Intl.message(
      'Every time you pass a level, you will get 5 golds',
      name: 'everyTimeYouPassALevelYouWillGet5',
      desc: '',
      args: [],
    );
  }

  /// `close`
  String get close {
    return Intl.message(
      'close',
      name: 'close',
      desc: '',
      args: [],
    );
  }

  /// `CAN'T WEAR`
  String get cant_wear {
    return Intl.message(
      'CAN\'T WEAR',
      name: 'cant_wear',
      desc: '',
      args: [],
    );
  }

  /// `It can grow out after {level} levels!`
  String pet_level_progress(Object level) {
    return Intl.message(
      'It can grow out after $level levels!',
      name: 'pet_level_progress',
      desc: '',
      args: [level],
    );
  }

  /// `It can grow out after {level} levels! Let the pet grow up`
  String it_can_grow_out_after(Object level) {
    return Intl.message(
      'It can grow out after $level levels! Let the pet grow up',
      name: 'it_can_grow_out_after',
      desc: '',
      args: [level],
    );
  }

  /// `Go see`
  String get go_see {
    return Intl.message(
      'Go see',
      name: 'go_see',
      desc: '',
      args: [],
    );
  }

  /// `Your eggs are about to hatch, come and have a look.`
  String get see_pet_tip {
    return Intl.message(
      'Your eggs are about to hatch, come and have a look.',
      name: 'see_pet_tip',
      desc: '',
      args: [],
    );
  }

  /// `Time Up`
  String get timeUp {
    return Intl.message(
      'Time Up',
      name: 'timeUp',
      desc: '',
      args: [],
    );
  }

  /// `Pass`
  String get notification_pass {
    return Intl.message(
      'Pass',
      name: 'notification_pass',
      desc: '',
      args: [],
    );
  }

  /// `more levels and the pet will be born`
  String get notification_more_levels {
    return Intl.message(
      'more levels and the pet will be born',
      name: 'notification_more_levels',
      desc: '',
      args: [],
    );
  }

  /// `Pets have a lot of costumes, go and see`
  String get notification_pets {
    return Intl.message(
      'Pets have a lot of costumes, go and see',
      name: 'notification_pets',
      desc: '',
      args: [],
    );
  }

  /// `I can help you after birth`
  String get iCanHelpYouAfterBirth {
    return Intl.message(
      'I can help you after birth',
      name: 'iCanHelpYouAfterBirth',
      desc: '',
      args: [],
    );
  }

  /// `No`
  String get egg_broken_no {
    return Intl.message(
      'No',
      name: 'egg_broken_no',
      desc: '',
      args: [],
    );
  }

  /// `Do you want to continue to challenge?`
  String get pet_continue {
    return Intl.message(
      'Do you want to continue to challenge?',
      name: 'pet_continue',
      desc: '',
      args: [],
    );
  }

  /// `New mode challenge`
  String get new_mode_challenge {
    return Intl.message(
      'New mode challenge',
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

  /// `Pet duck`
  String get pet_duck {
    return Intl.message(
      'Pet duck',
      name: 'pet_duck',
      desc: '',
      args: [],
    );
  }

  /// `The conversion ratio of gold coins is`
  String get the_conversion {
    return Intl.message(
      'The conversion ratio of gold coins is',
      name: 'the_conversion',
      desc: '',
      args: [],
    );
  }

  /// `, and an additional`
  String get and_an_additional {
    return Intl.message(
      ', and an additional',
      name: 'and_an_additional',
      desc: '',
      args: [],
    );
  }

  /// `of gold coins will be given away`
  String get of_gold_coins {
    return Intl.message(
      'of gold coins will be given away',
      name: 'of_gold_coins',
      desc: '',
      args: [],
    );
  }

  /// `Your pet will hatch in here!`
  String get home_tutorial_step1 {
    return Intl.message(
      'Your pet will hatch in here!',
      name: 'home_tutorial_step1',
      desc: '',
      args: [],
    );
  }

  /// `You can play in two different modes`
  String get home_tutorial_step2 {
    return Intl.message(
      'You can play in two different modes',
      name: 'home_tutorial_step2',
      desc: '',
      args: [],
    );
  }

  /// `Let’s get into the game now!`
  String get home_tutorial_step3 {
    return Intl.message(
      'Let’s get into the game now!',
      name: 'home_tutorial_step3',
      desc: '',
      args: [],
    );
  }

  /// `unknown`
  String get tab_lock_unknown {
    return Intl.message(
      'unknown',
      name: 'tab_lock_unknown',
      desc: '',
      args: [],
    );
  }

  /// `Level {level} unlocked`
  String levelUnlocked(Object level) {
    return Intl.message(
      'Level $level unlocked',
      name: 'levelUnlocked',
      desc: '',
      args: [level],
    );
  }

  /// `Story mode`
  String get story_mode {
    return Intl.message(
      'Story mode',
      name: 'story_mode',
      desc: '',
      args: [],
    );
  }

  /// `Special gameplay`
  String get special_gameplay {
    return Intl.message(
      'Special gameplay',
      name: 'special_gameplay',
      desc: '',
      args: [],
    );
  }

  /// `there are`
  String get there_are {
    return Intl.message(
      'there are',
      name: 'there_are',
      desc: '',
      args: [],
    );
  }

  /// ` {level} levels `
  String number_levels(Object level) {
    return Intl.message(
      ' $level levels ',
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

  /// `Rescue princess`
  String get rescue_princess {
    return Intl.message(
      'Rescue princess',
      name: 'rescue_princess',
      desc: '',
      args: [],
    );
  }

  /// `Help litter sister`
  String get help_litter_sister {
    return Intl.message(
      'Help litter sister',
      name: 'help_litter_sister',
      desc: '',
      args: [],
    );
  }

  /// `Person life`
  String get person_life {
    return Intl.message(
      'Person life',
      name: 'person_life',
      desc: '',
      args: [],
    );
  }

  /// `Escape from the castle`
  String get escape_from_the_castle {
    return Intl.message(
      'Escape from the castle',
      name: 'escape_from_the_castle',
      desc: '',
      args: [],
    );
  }

  /// `is unlocked, you want to play it?`
  String get is_unlocked_you_want_to_play_it {
    return Intl.message(
      'is unlocked, you want to play it?',
      name: 'is_unlocked_you_want_to_play_it',
      desc: '',
      args: [],
    );
  }

  /// `A bit messy, please clear it`
  String get iDontUnderstandPleaseClearIt {
    return Intl.message(
      'A bit messy, please clear it',
      name: 'iDontUnderstandPleaseClearIt',
      desc: '',
      args: [],
    );
  }

  /// `Start {mode} mode`
  String startMode(Object mode) {
    return Intl.message(
      'Start $mode mode',
      name: 'startMode',
      desc: '',
      args: [mode],
    );
  }

  /// `After {level} levels`
  String afterLevels(Object level) {
    return Intl.message(
      'After $level levels',
      name: 'afterLevels',
      desc: '',
      args: [level],
    );
  }

  /// `Not enough gold coins, go play the game!`
  String get not_enough_gold {
    return Intl.message(
      'Not enough gold coins, go play the game!',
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

  /// `You can upgrade the background here`
  String get petUpgradeGuideText {
    return Intl.message(
      'You can upgrade the background here',
      name: 'petUpgradeGuideText',
      desc: '',
      args: [],
    );
  }

  /// `Please let the pet be born first,`
  String get petUpgradeNoComplete {
    return Intl.message(
      'Please let the pet be born first,',
      name: 'petUpgradeNoComplete',
      desc: '',
      args: [],
    );
  }

  /// `Here you can change your pet clothes`
  String get petClothesGuideTip {
    return Intl.message(
      'Here you can change your pet clothes',
      name: 'petClothesGuideTip',
      desc: '',
      args: [],
    );
  }

  /// `Help me dress up, can you?`
  String get petSpeak1 {
    return Intl.message(
      'Help me dress up, can you?',
      name: 'petSpeak1',
      desc: '',
      args: [],
    );
  }

  /// `I want to be beautiful.`
  String get petSpeak2 {
    return Intl.message(
      'I want to be beautiful.',
      name: 'petSpeak2',
      desc: '',
      args: [],
    );
  }

  /// `Huh, go and see my nest.`
  String get petSpeak3 {
    return Intl.message(
      'Huh, go and see my nest.',
      name: 'petSpeak3',
      desc: '',
      args: [],
    );
  }

  /// `Am I cute?`
  String get petSpeak4 {
    return Intl.message(
      'Am I cute?',
      name: 'petSpeak4',
      desc: '',
      args: [],
    );
  }

  /// `{count} times left today`
  String countTimesLeftToday(Object count) {
    return Intl.message(
      '$count times left today',
      name: 'countTimesLeftToday',
      desc: '',
      args: [count],
    );
  }

  /// `The little duck has been rescued, let's take a look.`
  String get goToLookNewPet {
    return Intl.message(
      'The little duck has been rescued, let\'s take a look.',
      name: 'goToLookNewPet',
      desc: '',
      args: [],
    );
  }

  /// `Pet level`
  String get pet_level {
    return Intl.message(
      'Pet level',
      name: 'pet_level',
      desc: '',
      args: [],
    );
  }

  /// `Reward free coins`
  String get reward_of_gold {
    return Intl.message(
      'Reward free coins',
      name: 'reward_of_gold',
      desc: '',
      args: [],
    );
  }

  /// `Special level`
  String get special_level {
    return Intl.message(
      'Special level',
      name: 'special_level',
      desc: '',
      args: [],
    );
  }

  /// `survival on a Deserted Island`
  String get survivalonadesertedisland {
    return Intl.message(
      'survival on a Deserted Island',
      name: 'survivalonadesertedisland',
      desc: '',
      args: [],
    );
  }

  /// `Would you like to help Duck?`
  String get wouldYouLikeToHelpDuck {
    return Intl.message(
      'Would you like to help Duck?',
      name: 'wouldYouLikeToHelpDuck',
      desc: '',
      args: [],
    );
  }

  /// `Save my child!!!`
  String get saveMyChild {
    return Intl.message(
      'Save my child!!!',
      name: 'saveMyChild',
      desc: '',
      args: [],
    );
  }

  /// `Completed`
  String get cleared {
    return Intl.message(
      'Completed',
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

  /// `PET LEVEL`
  String get petLevel {
    return Intl.message(
      'PET LEVEL',
      name: 'petLevel',
      desc: '',
      args: [],
    );
  }

  /// `Santa is in trouble, help him!!!`
  String get santaClausIsInTroubleHelpHim {
    return Intl.message(
      'Santa is in trouble, help him!!!',
      name: 'santaClausIsInTroubleHelpHim',
      desc: '',
      args: [],
    );
  }

  /// `I don't like being a roast duck`
  String get petSpeak5 {
    return Intl.message(
      'I don\'t like being a roast duck',
      name: 'petSpeak5',
      desc: '',
      args: [],
    );
  }

  /// `Now you need to guess what to draw!`
  String get nowYouNeedToGuessWhatToDraw {
    return Intl.message(
      'Now you need to guess what to draw!',
      name: 'nowYouNeedToGuessWhatToDraw',
      desc: '',
      args: [],
    );
  }

  /// `Novice tips`
  String get noviceTips {
    return Intl.message(
      'Novice tips',
      name: 'noviceTips',
      desc: '',
      args: [],
    );
  }

  /// `Painting`
  String get painting {
    return Intl.message(
      'Painting',
      name: 'painting',
      desc: '',
      args: [],
    );
  }

  /// `Your pet duck is born`
  String get yourPetDuckIsBornGoAndSee {
    return Intl.message(
      'Your pet duck is born',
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

  /// `See Ending`
  String get seeEnding {
    return Intl.message(
      'See Ending',
      name: 'seeEnding',
      desc: '',
      args: [],
    );
  }

  /// `play`
  String get play {
    return Intl.message(
      'play',
      name: 'play',
      desc: '',
      args: [],
    );
  }

  /// `Time is up, switch to a new level`
  String get timeOutChangeNewLevel {
    return Intl.message(
      'Time is up, switch to a new level',
      name: 'timeOutChangeNewLevel',
      desc: '',
      args: [],
    );
  }

  /// `This is a limited time level`
  String get thisIsALimitedTimeLevel {
    return Intl.message(
      'This is a limited time level',
      name: 'thisIsALimitedTimeLevel',
      desc: '',
      args: [],
    );
  }

  /// `Do you want to see the ending?`
  String get doYouWantToCheckTheEnding {
    return Intl.message(
      'Do you want to see the ending?',
      name: 'doYouWantToCheckTheEnding',
      desc: '',
      args: [],
    );
  }

  /// `The princess and the prince live happily together.`
  String get princeEndTitle {
    return Intl.message(
      'The princess and the prince live happily together.',
      name: 'princeEndTitle',
      desc: '',
      args: [],
    );
  }

  /// `I was thinking where did you go`
  String get pet_welcome1 {
    return Intl.message(
      'I was thinking where did you go',
      name: 'pet_welcome1',
      desc: '',
      args: [],
    );
  }

  /// `Why haven't you come back for so long`
  String get pet_welcome2 {
    return Intl.message(
      'Why haven\'t you come back for so long',
      name: 'pet_welcome2',
      desc: '',
      args: [],
    );
  }

  /// `Welcome back, there are many things to do`
  String get pet_welcome3 {
    return Intl.message(
      'Welcome back, there are many things to do',
      name: 'pet_welcome3',
      desc: '',
      args: [],
    );
  }

  /// `Welcome back`
  String get welcome_back {
    return Intl.message(
      'Welcome back',
      name: 'welcome_back',
      desc: '',
      args: [],
    );
  }

  /// `Please upgrade the scene to level {level} first`
  String pet_challenge_lock_tip(Object level) {
    return Intl.message(
      'Please upgrade the scene to level $level first',
      name: 'pet_challenge_lock_tip',
      desc: '',
      args: [level],
    );
  }

  /// `Main scene {level} levels can be challenged`
  String mainSceneLevelLevelsCanBeChallenged(Object level) {
    return Intl.message(
      'Main scene $level levels can be challenged',
      name: 'mainSceneLevelLevelsCanBeChallenged',
      desc: '',
      args: [level],
    );
  }

  /// `The main scene level is not enough`
  String get mainSceneNotEnough {
    return Intl.message(
      'The main scene level is not enough',
      name: 'mainSceneNotEnough',
      desc: '',
      args: [],
    );
  }

  /// `There are multiple answers, list only one`
  String get thereAreMultipleAnswersListOnlyOne {
    return Intl.message(
      'There are multiple answers, list only one',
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

  /// `Draw the answer`
  String get drawTheAnswer {
    return Intl.message(
      'Draw the answer',
      name: 'drawTheAnswer',
      desc: '',
      args: [],
    );
  }

  /// `Erase the answer`
  String get eraseTheAnswer {
    return Intl.message(
      'Erase the answer',
      name: 'eraseTheAnswer',
      desc: '',
      args: [],
    );
  }

  /// `FAMILY TASKS`
  String get familyTasks {
    return Intl.message(
      'FAMILY TASKS',
      name: 'familyTasks',
      desc: '',
      args: [],
    );
  }

  /// `Special task`
  String get specialTask {
    return Intl.message(
      'Special task',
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

  /// `This reward:`
  String get thisReward {
    return Intl.message(
      'This reward:',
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

  /// `{taskName} task completed`
  String TaskToComplete(Object taskName) {
    return Intl.message(
      '$taskName task completed',
      name: 'TaskToComplete',
      desc: '',
      args: [taskName],
    );
  }

  /// `Go and have a look!`
  String get GoAndHaveALook {
    return Intl.message(
      'Go and have a look!',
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

  /// `Pack the clothes`
  String get packClothes {
    return Intl.message(
      'Pack the clothes',
      name: 'packClothes',
      desc: '',
      args: [],
    );
  }

  /// `Clean the bathtub`
  String get cleanTheBathtub {
    return Intl.message(
      'Clean the bathtub',
      name: 'cleanTheBathtub',
      desc: '',
      args: [],
    );
  }

  /// `Find clothes`
  String get findClothes {
    return Intl.message(
      'Find clothes',
      name: 'findClothes',
      desc: '',
      args: [],
    );
  }

  /// `Wash the toilet`
  String get washTheToilet {
    return Intl.message(
      'Wash the toilet',
      name: 'washTheToilet',
      desc: '',
      args: [],
    );
  }

  /// `Buy a broom`
  String get buyBroom {
    return Intl.message(
      'Buy a broom',
      name: 'buyBroom',
      desc: '',
      args: [],
    );
  }

  /// `Guide the Duckling ToLearn`
  String get guideTheDucklingToLearn {
    return Intl.message(
      'Guide the Duckling ToLearn',
      name: 'guideTheDucklingToLearn',
      desc: '',
      args: [],
    );
  }

  /// `Guide the duckling exercise`
  String get guideTheDucklingExercise {
    return Intl.message(
      'Guide the duckling exercise',
      name: 'guideTheDucklingExercise',
      desc: '',
      args: [],
    );
  }

  /// `Organize Duck Games`
  String get organizeDuckGames {
    return Intl.message(
      'Organize Duck Games',
      name: 'organizeDuckGames',
      desc: '',
      args: [],
    );
  }

  /// `Organize a duck dinner`
  String get organizeADuckDinner {
    return Intl.message(
      'Organize a duck dinner',
      name: 'organizeADuckDinner',
      desc: '',
      args: [],
    );
  }

  /// `Organize duck Tours`
  String get organizeDuckTour {
    return Intl.message(
      'Organize duck Tours',
      name: 'organizeDuckTour',
      desc: '',
      args: [],
    );
  }

  /// `baby`
  String get baby {
    return Intl.message(
      'baby',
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

  /// `apprentice`
  String get apprentice {
    return Intl.message(
      'apprentice',
      name: 'apprentice',
      desc: '',
      args: [],
    );
  }

  /// `juvenile`
  String get juvenile {
    return Intl.message(
      'juvenile',
      name: 'juvenile',
      desc: '',
      args: [],
    );
  }

  /// `youth`
  String get youth {
    return Intl.message(
      'youth',
      name: 'youth',
      desc: '',
      args: [],
    );
  }

  /// `talent`
  String get talent {
    return Intl.message(
      'talent',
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

  /// `master's degree`
  String get mastersDegree {
    return Intl.message(
      'master\'s degree',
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

  /// `Postdoc`
  String get postdoc {
    return Intl.message(
      'Postdoc',
      name: 'postdoc',
      desc: '',
      args: [],
    );
  }

  /// `professor`
  String get professor {
    return Intl.message(
      'professor',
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

  /// `Rescue baby duck`
  String get rescueBabyDuck {
    return Intl.message(
      'Rescue baby duck',
      name: 'rescueBabyDuck',
      desc: '',
      args: [],
    );
  }

  /// `Every time you pass a level, you can get a little duck.`
  String get everyTimeYouPassALevelYouCanSaveA {
    return Intl.message(
      'Every time you pass a level, you can get a little duck.',
      name: 'everyTimeYouPassALevelYouCanSaveA',
      desc: '',
      args: [],
    );
  }

  /// `Duck rank`
  String get duckGrade {
    return Intl.message(
      'Duck rank',
      name: 'duckGrade',
      desc: '',
      args: [],
    );
  }

  /// `User answer`
  String get userAnswer {
    return Intl.message(
      'User answer',
      name: 'userAnswer',
      desc: '',
      args: [],
    );
  }

  /// `I have new clothes after`
  String get pass_level_new_clothes_tip_before {
    return Intl.message(
      'I have new clothes after',
      name: 'pass_level_new_clothes_tip_before',
      desc: '',
      args: [],
    );
  }

  /// ``
  String get pass_level_new_clothes_tip_after {
    return Intl.message(
      '',
      name: 'pass_level_new_clothes_tip_after',
      desc: '',
      args: [],
    );
  }

  /// `{level} levels`
  String numberPass(Object level) {
    return Intl.message(
      '$level levels',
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

  /// `GET`
  String get get {
    return Intl.message(
      'GET',
      name: 'get',
      desc: '',
      args: [],
    );
  }

  /// `I'm back after upgrading`
  String get im_back_after_upgrading {
    return Intl.message(
      'I\'m back after upgrading',
      name: 'im_back_after_upgrading',
      desc: '',
      args: [],
    );
  }

  /// `Duck is back to help you`
  String get duck_is_back_to_help_you {
    return Intl.message(
      'Duck is back to help you',
      name: 'duck_is_back_to_help_you',
      desc: '',
      args: [],
    );
  }

  /// `Help me upgrade my home?`
  String get help_me_upgrade_my_home {
    return Intl.message(
      'Help me upgrade my home?',
      name: 'help_me_upgrade_my_home',
      desc: '',
      args: [],
    );
  }

  /// `I need a scene {level} level before I go back`
  String pet_leaving_comeback(Object level) {
    return Intl.message(
      'I need a scene $level level before I go back',
      name: 'pet_leaving_comeback',
      desc: '',
      args: [level],
    );
  }

  /// `Answers drawn by other users`
  String get answers_draw_by_other_users {
    return Intl.message(
      'Answers drawn by other users',
      name: 'answers_draw_by_other_users',
      desc: '',
      args: [],
    );
  }

  /// `Buy daily necessities`
  String get buyGroceries {
    return Intl.message(
      'Buy daily necessities',
      name: 'buyGroceries',
      desc: '',
      args: [],
    );
  }

  /// `Cook`
  String get cookAMeal {
    return Intl.message(
      'Cook',
      name: 'cookAMeal',
      desc: '',
      args: [],
    );
  }

  /// `The child wants to set off firecrackers and help her!!! `
  String get theChildWantsToSetOffFirecrackersAndHelpHer {
    return Intl.message(
      'The child wants to set off firecrackers and help her!!! ',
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