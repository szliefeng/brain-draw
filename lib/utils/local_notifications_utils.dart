import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/dialog/pet_task_dialog/pet_family_task_dialog.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

class LocalNotificationsUtils {
  static LocalNotificationsUtils get instance => _getInstance();

  static LocalNotificationsUtils? _instance;

  static LocalNotificationsUtils _getInstance() {
    if (_instance == null) {
      _instance = LocalNotificationsUtils._();
    }
    return _instance!;
  }

  LocalNotificationsUtils._();

late   AndroidInitializationSettings _initializationSettingsAndroid;
late   DarwinInitializationSettings _initializationSettingsIOS;
late   InitializationSettings _initializationSettings;
late   FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin;

  Future initNotifications(BuildContext context) async {
    await _configureLocalTimeZone();

    _flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();
    _initializationSettingsAndroid = AndroidInitializationSettings('app_icon');
    _initializationSettingsIOS = DarwinInitializationSettings(requestAlertPermission: false, requestBadgePermission: false, requestSoundPermission: false);
    _initializationSettings = InitializationSettings(android: _initializationSettingsAndroid, iOS: _initializationSettingsIOS);
    _flutterLocalNotificationsPlugin.initialize(_initializationSettings, onDidReceiveNotificationResponse: (response) async {
      umengEvent(name: 'click_task_ntf');
      final String? payload = response.payload;
      if (payload != null) {
        debugPrint('notification payload: $payload');
      }
      PageConfig.instance.popToHome(context);
      showPetFamilyTaskDialog(context);
      return;
    });
  }

  Future<void> _configureLocalTimeZone() async {
    tz.initializeTimeZones();
    final TimezoneInfo timeZoneInfo = await FlutterTimezone.getLocalTimezone();
    tz.setLocalLocation(tz.getLocation(timeZoneInfo.identifier));
  }

  Future<void> showZonedScheduleNotification(int id, int time, BuildContext context, String taskName) async {
    await _flutterLocalNotificationsPlugin.zonedSchedule(
        id,
        S.of(context).TaskToComplete(taskName),
        S.of(context).GoAndHaveALook,
        tz.TZDateTime.now(tz.local).add(Duration(seconds: (time / 1000).ceil())),
        const NotificationDetails(
            android: AndroidNotificationDetails('Brain_draw_id', 'Brain draw', channelDescription:'Best brain game',
                importance: Importance.max, priority: Priority.high)),
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle);
  }

  Future<void> showNotification(int id, String taskName, BuildContext context) async {
    final notificationDetails = const NotificationDetails(android: AndroidNotificationDetails('Brain_draw_id', 'Brain draw', channelDescription:'Best brain game',
            importance: Importance.max, priority: Priority.high));
    await _flutterLocalNotificationsPlugin.show(
        id, S.of(context).TaskToComplete(taskName), S.of(context).GoAndHaveALook, notificationDetails);
  }

  Future<void> cancelAllNotifications() async {
    await _flutterLocalNotificationsPlugin.cancelAll();
  }

  Future<bool?> iosRequestPermission() async {
    return await _flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<IOSFlutterLocalNotificationsPlugin>()
        ?.requestPermissions(
          alert: true,
          badge: true,
          sound: true,
        );
  }
}
