import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/utils/file_util.dart';
import 'package:flutter/material.dart';

import 'package:tflite/tflite.dart';
import 'package:image/image.dart' as img;

typedef DetectCallback(List recognitions);

class TfliteUtils {
  static TfliteUtils get instance => _getInstance();

  static TfliteUtils _instance;

  static TfliteUtils _getInstance() {
    if (_instance == null) {
      _instance = TfliteUtils._();
    }
    return _instance;
  }

  TfliteUtils._() {
    _loadModel();
  }

  bool _isDetecting = false;

  bool _isLoad = false;

  //识别是否可用
  bool get isDetectAvailable => !_isDetecting && _isLoad;

  Future _loadModel() async {
    _close();
    String result = await Tflite.loadModel(
      model: 'assets/happy.tflite',
      labels: 'assets/labels.txt',
    );
    debugPrint('loadModel: $result');
    umengEvent(name: "load_tflite_result", label: result);
    FileUtil.writeStringToFile("tflite.txt", "'loadModel: $result'");

    if (result != null) _isLoad = true;
  }

  Future detectImage(ui.Image image, int paintIndex, DetectCallback callback) async {
    if (!_isLoad) return;

    if (_isDetecting) return;
    _isDetecting = true;

    ByteData byteData = await image.toByteData(format: ui.ImageByteFormat.png);

    image.dispose();

    Uint8List bytes = byteData.buffer.asUint8List();

    List recognitions = await _detect(bytes, paintIndex);

    if (recognitions != null) callback(recognitions);

    _isDetecting = false;
  }

  Future<List> _detect(Uint8List uint8list, int paintIndex) async {
    img.Image oriImage = img.decodeImage(uint8list);
    img.Image resizeImage = img.copyResize(oriImage, width: 28, height: 28);

    Uint8List bytes = _imageToByteList(resizeImage, 28);

    var recognitions = await Tflite.runModelOnBinary(
      binary: bytes,
      numResults: 3, //第一次取一个，第二次取两个，之后取三个
      threshold: 0.01, //阈值， 大于这个值才会返回
    ).catchError((msg) {
      debugPrint('tflite检测出错：$msg');
      umengEvent(name: "tflite_detect_error", label: msg);
      FileUtil.writeStringToFile("tflite.txt", "'loadModel: $msg'");
    });

    return recognitions;
  }

  Uint8List _imageToByteList(img.Image image, int inputSize) {
    var convertedBytes = Float32List(1 * inputSize * inputSize);
    var buffer = Float32List.view(convertedBytes.buffer);
    int pixelIndex = 0;
    for (var i = 0; i < inputSize; i++) {
      for (var j = 0; j < inputSize; j++) {
        var pixel = image.getPixel(j, i);

        int temp = pixel & 0x000000ff;

        buffer[pixelIndex] = 1.0 * temp / 255;

        pixelIndex++;
      }
    }
    return convertedBytes.buffer.asUint8List();
  }

  void _close() {
    _isLoad = false;
    Tflite.close().catchError((msg) => debugPrint('Tflite.close error: $msg'));
  }
}
