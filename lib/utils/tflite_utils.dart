import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';

import 'package:tflite/tflite.dart';
import 'package:image/image.dart' as img;
import 'package:tuple/tuple.dart';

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

    if (result != null) _isLoad = true;
  }

  Future<Tuple2<List,List>> detectImage(ui.Image image, int paintIndex, int numResults, double threshold) async {
    if (!_isLoad) return null;

    if (_isDetecting) return null;
    _isDetecting = true;

    ByteData byteData = await image.toByteData(format: ui.ImageByteFormat.png);

    Uint8List bytes = byteData.buffer.asUint8List();

    Tuple2<List,List> recognitions = await _detect(bytes, paintIndex, numResults, threshold);

    _isDetecting = false;

    return recognitions;
  }

  Future<Tuple2<List,List>> _detect(Uint8List uint8list, int paintIndex, int numResults, double threshold) async {
    img.Image oriImage = img.decodeImage(uint8list);
    img.Image resizeImage = img.copyResize(oriImage, width: 28, height: 28);

    Uint8List bytes = _imageToByteList(resizeImage, 28);

    var recognitions = await Tflite.runModelOnBinary(
      binary: bytes,
      numResults: numResults,
      threshold: threshold, //阈值， 大于这个值才会返回
    ).catchError((msg) {
      debugPrint('tflite检测出错：$msg');
    });

    debugPrint("recognitions --> ${recognitions}");

    var recognitions2 = await Tflite.runModelOnBinary(
      binary: bytes,
      numResults: numResults + 60,
      threshold: 0, //阈值， 大于这个值才会返回
    ).catchError((msg) {
      debugPrint('tflite检测出错：$msg');
    });

    return Tuple2(recognitions,recognitions2);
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
