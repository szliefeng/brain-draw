import 'dart:isolate';
import 'dart:ui';
import 'package:flutter/services.dart';
import 'package:image/image.dart' as img;

import 'image_util.dart';

typedef void PixelsListener(List<List<int>> pixels);

class ErasePixelsHelper {
  static ErasePixelsHelper get instance => _getInstance();

  static late ErasePixelsHelper _instance;

  static ErasePixelsHelper _getInstance() {
    if (_instance == null) {
      _instance = ErasePixelsHelper._();
    }
    return _instance;
  }

late   SendPort _sendPort;

  int _id = 0;

  Map<int, PixelsListener> _listeners = {};

  ErasePixelsHelper._();

  Future init() async {
    var receivePort = ReceivePort();
    receivePort.listen((message) {
      if (message is List) {
        if (message[0] == 0) {
          _sendPort = message[1];
        } else if (message[0] == 1) {
          List<List<int>> pixels = message[1];
          int id = message[2];

          if (_listeners.containsKey(id)) {
            _listeners[id]?.call(pixels);
            _listeners.remove(id);
          }
        }
      }
    });
    await Isolate.spawn(_getPixes, receivePort.sendPort);
  }

  int send(Size size, ByteData byteData, PixelsListener listener) {
    int id = _id;
    _id++;
    _listeners.putIfAbsent(id, () => listener);
    _sendPort?.send([size.width, size.height, byteData, id]);
    return id;
  }

  void removeListener(int id) {
    if (_listeners.containsKey(id)) _listeners.remove(id);
  }

  static void _getPixes(SendPort sendPort) {
    var receivePort = new ReceivePort();
    sendPort.send([0, receivePort.sendPort]);

    receivePort.listen((message) async {
      if (message is List) {
        var width = message[0];
        var height = message[1];
        var byteData = message[2];
        var id = message[3];

        final uint8list = byteData.buffer.asUint8List();
        var decodePng = img.decodePng(uint8list);

        var resize = img.copyResize(decodePng!, width: width.toInt(), height: height.toInt());
        var pixes = await ImageUtils.getPixes(resize);

        sendPort.send([1, pixes, id]);
      }
    });
  }
}
