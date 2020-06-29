#import "FlutterUmplusPlugin.h"
#import <UMAnalytics/MobClick.h>
#import <UMAnalytics/MobClickGameAnalytics.h>
#import <UMCommon/UMCommon.h>
#import <UMCommonLog/UMCommonLogHeaders.h>
#import <UMErrorCatch/UMErrorCatch.h>

@implementation FlutterUmplusPlugin {
}

+ (void)registerWithRegistrar:(NSObject<FlutterPluginRegistrar> *)registrar {
  FlutterMethodChannel *channel =
      [FlutterMethodChannel methodChannelWithName:@"ygmpkk/flutter_umplus"
                                  binaryMessenger:[registrar messenger]];
  FlutterUmplusPlugin *instance = [[FlutterUmplusPlugin alloc] init];
  [registrar addMethodCallDelegate:instance channel:channel];
}

- (void)handleMethodCall:(FlutterMethodCall *)call
                  result:(FlutterResult)result {
  if ([@"getPlatformVersion" isEqualToString:call.method]) {
    result([@"iOS "
        stringByAppendingString:[[UIDevice currentDevice] systemVersion]]);
  } else if ([@"init" isEqualToString:call.method]) {
    [self initSetup:call result:result];
  } else if ([@"logPageView" isEqualToString:call.method]) {
    [self logPageView:call result:result];
  } else if ([@"beginPageView" isEqualToString:call.method]) {
    [self beginPageView:call result:result];
  } else if ([@"endPageView" isEqualToString:call.method]) {
    [self endPageView:call result:result];
  } else if ([@"event" isEqualToString:call.method]) {
    [self event:call result:result];
    result(nil);
  } else if([@"startLevel" isEqualToString:call.method]){
    [self startLevel:call result:result];
  } else if([@"finishLevel" isEqualToString:call.method]){
    [self finishLevel:call result:result];
  } else if([@"failLevel" isEqualToString:call.method]){
    [self failLevel:call result:result];
  } else if([@"setPlayerLevel" isEqualToString:call.method]){
     [self setPlayerLevel:call result:result];
   } else {
    result(FlutterMethodNotImplemented);
  }
}

- (void)initSetup:(FlutterMethodCall *)call result:(FlutterResult)result {
  NSString *appKey = call.arguments[@"key"];
  NSString *channel = call.arguments[@"channel"];
  
  BOOL logEnable = [call.arguments[@"logEnable"] boolValue];
  BOOL encrypt = [call.arguments[@"encrypt"] boolValue];
  BOOL reportCrash = [call.arguments[@"reportCrash"] boolValue];

  [UMCommonLogManager setUpUMCommonLogManager];

  [UMConfigure setLogEnabled:logEnable];
  [UMConfigure setEncryptEnabled:encrypt];
  NSString *deviceID = [UMConfigure deviceIDForIntegration];
  NSLog(@"集成测试的deviceID:%@", deviceID);

  [UMConfigure initWithAppkey:appKey channel:channel];
    
  [MobClick setScenarioType:E_UM_GAME];
    
  [MobClick setCrashReportEnabled:reportCrash];

  [UMErrorCatch initErrorCatch];
  result(nil);
}

- (void)beginPageView:(FlutterMethodCall *)call result:(FlutterResult)result {
  NSString *name = call.arguments[@"name"];

  [MobClick beginLogPageView:name];

  result(nil);
}

- (void)endPageView:(FlutterMethodCall *)call result:(FlutterResult)result {
  NSString *name = call.arguments[@"name"];

  [MobClick endLogPageView:name];
  result(nil);
}

- (void)logPageView:(FlutterMethodCall *)call result:(FlutterResult)result {
  NSString *name = call.arguments[@"name"];
  int seconds = [call.arguments[@"seconds"] intValue];

  [MobClick logPageView:name seconds:seconds];

  result(nil);
}

- (void)event:(FlutterMethodCall *)call result:(FlutterResult)result {
  NSString *name = call.arguments[@"name"];
  NSString *label = call.arguments[@"label"];
  NSDictionary *map = call.arguments[@"map"];

  if(map && map != [NSNull null]){
    [MobClick event:name attributes:map];
  }else if(label != nil && label != NULL){
    [MobClick event:name label:label];
  }else{
    [MobClick event:name];
  }
    
  result(nil);
}

- (void)startLevel:(FlutterMethodCall *)call result:(FlutterResult)result {
  NSString *level = call.arguments[@"level"];

  [MobClickGameAnalytics startLevel:level];

  result(nil);
}

- (void)finishLevel:(FlutterMethodCall *)call result:(FlutterResult)result {
  NSString *level = call.arguments[@"level"];

  [MobClickGameAnalytics finishLevel:level];

  result(nil);
}

- (void)failLevel:(FlutterMethodCall *)call result:(FlutterResult)result {
  NSString *level = call.arguments[@"level"];
 
  [MobClickGameAnalytics failLevel:level];

  result(nil);
}

- (void)setPlayerLevel:(FlutterMethodCall *)call result:(FlutterResult)result {
  int level = [call.arguments[@"level"] intValue];
 
  [MobClickGameAnalytics setUserLevelId: level];

  result(nil);
}

@end
