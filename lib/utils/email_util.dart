import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/cupertino.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';

void sendEmail(BuildContext context, {address = 'mailto:happy.ai.app@outlook.com'}) async {
  PackageInfo packageInfo = await PackageInfo.fromPlatform();

  DeviceInfoPlugin deviceInfoPlugin = DeviceInfoPlugin();

  String deviceInfo = '';

  if (Platform.isAndroid) {
    AndroidDeviceInfo androidDeviceInfo = await deviceInfoPlugin.androidInfo;
    deviceInfo = '${androidDeviceInfo.model}(Android ${androidDeviceInfo.version.release})';
  } else if (Platform.isIOS) {
    IosDeviceInfo iosDeviceInfo = await deviceInfoPlugin.iosInfo;
    deviceInfo = '${iosDeviceInfo.utsname.machine}(${iosDeviceInfo.systemName} ${iosDeviceInfo.systemVersion})';
  }

  if (address.startsWith('mailto:')) {
    address = address.replaceFirst('mailto:', '');
  }

  String subject = 'Feedback from ${packageInfo.appName}\n${packageInfo.version}(${packageInfo.buildNumber})\n$deviceInfo';
//  String body = '\n\n\n\n\n-------------------------------------\n${packageInfo.version}(${packageInfo.buildNumber})\n$deviceInfo';

//  var url = 'mailto:$address?subject=${Uri.encodeComponent(subject)}&body=${Uri.encodeComponent(body)}';
  var url = 'mailto:$address?subject=${Uri.encodeComponent(subject)}';
  debugPrint('url: $url');
  if (await canLaunch(url)) {
    launch(url).catchError((error) => debugPrint('launch error: $error'));
  }
}
