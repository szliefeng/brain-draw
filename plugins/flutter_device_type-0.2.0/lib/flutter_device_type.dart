library flutter_device_type;

import 'dart:ui' as ui;
import 'dart:io';

class Device{
  static double devicePixelRatio = ui.window.devicePixelRatio;
  static ui.Size size = ui.window.physicalSize;
  static double width = size.width;
  static double height = size.height;
  static double screenWidth = width / devicePixelRatio;
  static double screenHeight = height / devicePixelRatio;
  static ui.Size screenSize = new ui.Size(screenWidth, screenHeight);
  final bool isTablet;
  static Device _device;

  Device({this.isTablet});

  factory Device.get(){
    if( _device != null )
      return _device;

    bool isTablet;

//    if(devicePixelRatio < 2 && (width >= 1000 || height >= 1000)) {
//      isTablet = true;
//      isPhone = false;
//    }
//    else if(devicePixelRatio == 2 && (width >= 1920 || height >= 1920)) {
//      isTablet = true;
//      isPhone = false;
//    }
    if(devicePixelRatio == 2 && (width >= 1920 || height >= 1920)) {
      isTablet = true;
    }
    else {
      isTablet = false;
    }

    return _device = new Device(
        isTablet: isTablet,
    );
  }
}
