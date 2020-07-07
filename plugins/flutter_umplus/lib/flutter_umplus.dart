import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

class FlutterUmplus {
  static const MethodChannel _channel = const MethodChannel('ygmpkk/flutter_umplus');

  static Future<String> get platformVersion async {
    final String version = await _channel.invokeMethod('getPlatformVersion');
    return version;
  }

  static Future<bool> init(
    String key, {
    String channel,
    bool reportCrash = true,
    bool encrypt = false,
    bool logEnable = false,
  }) {
    Map<String, dynamic> args = {"key": key, "channel": channel ?? ''};

    if (reportCrash != null) {
      args["reportCrash"] = reportCrash;
    }

    if (encrypt != null) {
      args["encrypt"] = encrypt;
    }

    if (logEnable != null) {
      args["logEnable"] = logEnable;
    }

    _channel.invokeMethod("init", args);
    return new Future.value(true);
  }

  /// 打开页面时进行统计
  /// [name]
  static Future<Null> beginPageView(String name) async {
    _channel.invokeMethod("beginPageView", {"name": name});
  }

  /// 关闭页面时结束统计
  /// [name]
  static Future<Null> endPageView(String name) async {
    _channel.invokeMethod("endPageView", {"name": name});
  }

  /// 登陆统计
  /// [id]
  /// [interval]
  static Future<Null> logPageView(String name, {int seconds}) async {
    _channel.invokeMethod("logPageView", {"name": name, seconds: seconds});
  }

  /// 计数事件统计
  /// [eventId]  当前统计的事件ID
  /// [label] 事件的标签属性
  static Future<Null> event(String name, {String label, Map<String, String> map}) async {
    _channel.invokeMethod("event", {"name": name, "label": label, "map" : map});
  }

  /// 关卡统计
  /// [level]  关卡ID
  static Future<Null> startLevel(String level) async {
    debugPrint("startLevel --> $level");
    _channel.invokeMethod("startLevel", {"level": level});
  }
  /// 关卡统计
  /// [level]  关卡ID
  static Future<Null> finishLevel(String level) async {
    debugPrint("finishLevel --> $level");
    _channel.invokeMethod("finishLevel", {"level": level});
  }
  /// 关卡统计
  /// [level]  关卡ID
  static Future<Null> failLevel(String level) async {
    debugPrint("failLevel --> $level");
    _channel.invokeMethod("failLevel", {"level": level});
  }
  /// 等级统计
  /// [level]  关卡ID
  static Future<Null> setPlayerLevel(int level) async {
    _channel.invokeMethod("setPlayerLevel", {"level": level});
  }
  /// 上传错误日志  iOS不支持
  /// [error]  错误日志
  static Future<Null> reportError(String error) async {
    //友盟iOS不支持 自定义上传错误日志
    if(Platform.isIOS) return;
    _channel.invokeMethod("reportError", {"error": error});
  }
}
