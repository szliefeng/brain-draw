import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:tflite_flutter/tflite_flutter.dart';
import 'package:image/image.dart' as img;
import 'package:tuple/tuple.dart';

typedef DetectCallback(List recognitions);

class TfliteUtils {
  static TfliteUtils get instance => _getInstance();

  static TfliteUtils? _instance;

  static TfliteUtils _getInstance() {
    if (_instance == null) {
      _instance = TfliteUtils._();
    }
    return _instance!;
  }

  Interpreter? _interpreter;

  List<String> _labels = [];

  bool _isDetecting = false;

  bool _isLoad = false;

  //识别是否可用
  bool get isDetectAvailable => !_isDetecting && _isLoad;

  TfliteUtils._() {
    _loadModel();
  }

  Future _loadModel() async {
    _close();
    try {
      _interpreter = await Interpreter.fromAsset('assets/happy.tflite');
      _isLoad = true;
      final String labelData = await rootBundle.loadString('assets/labels.txt');
      _labels = labelData
          .split('\n')
          .map((e) => e.trim())
          .where((e) => e.isNotEmpty)
          .toList();
      debugPrint('loadModel success, labels: ${_labels.length}');
    } catch (e) {
      debugPrint('loadModel error: $e');
    }
  }

  Future<Tuple2<List, List>?> detectImage(
      ui.Image image, int paintIndex, int numResults, double threshold) async {
    if (!_isLoad || _isDetecting) return null;
    _isDetecting = true;

    try {
      ByteData byteData = (await image.toByteData(format: ui.ImageByteFormat.png))!;

      Uint8List bytes = byteData.buffer.asUint8List();

      Tuple2<List, List>? recognitions =
          await _detect(bytes, numResults, threshold);

      return recognitions;
    } finally {
      _isDetecting = false;
    }
  }

  Future<Tuple2<List, List>?> _detect(
      Uint8List uint8list, int numResults, double threshold) async {
    final Interpreter? interpreter = _interpreter;
    if (interpreter == null) return null;

    img.Image oriImage = img.decodeImage(uint8list)!;
    if (oriImage == null) return null;
    img.Image resizeImage = img.copyResize(oriImage, width: 28, height: 28);

    Float32List inputBytes = _imageToByteList(resizeImage, 28);

    // 输入形状 [1, 28, 28, 1]
    final input = inputBytes.toList().reshape([1, 28, 28, 1]);

    // 模型有多个输出张量（如 output 与 output_argmax），需为每个输出分配对应形状的空间
    final List<Tensor> outputTensors = interpreter.getOutputTensors();
    final Map<int, Object> outputs = {};
    int firstOutputSize = 1;
    for (int i = 0; i < outputTensors.length; i++) {
      final List<int> outputShape = outputTensors[i].shape;
      int outputSize = 1;
      for (final s in outputShape) {
        outputSize *= s;
      }
      if (i == 0) firstOutputSize = outputSize;
      outputs[i] = List.filled(outputSize, 0.0).reshape(outputShape);
    }

    interpreter.runForMultipleInputs([input], outputs);

    // 取第一个输出张量（概率分布，如 [1, 345]）
    final List output = outputs[0]! as List;

    final List<Map<String, dynamic>> recognitions =
        _topK(output, numResults, threshold);
    final List<Map<String, dynamic>> recognitions2 =
        _topK(output, firstOutputSize, 0);

    debugPrint("recognitions --> $recognitions");

    return Tuple2(recognitions, recognitions2);
  }

  /// 从模型输出中取置信度最高的 numResults 项，并过滤掉低于 threshold 的项
  List<Map<String, dynamic>> _topK(List output, int numResults, double threshold) {
    List<double> scores;
    if (output.isNotEmpty && output.first is List) {
      scores = (output.first as List).cast<double>();
    } else {
      scores = output.cast<double>();
    }

    final List<MapEntry<int, double>> indexed = [];
    for (int i = 0; i < scores.length; i++) {
      indexed.add(MapEntry(i, scores[i]));
    }
    indexed.sort((a, b) => b.value.compareTo(a.value));

    final List<Map<String, dynamic>> result = [];
    for (final e in indexed.take(numResults)) {
      if (e.value < threshold) continue;
      result.add({
        'index': e.key,
        'label': _labels.length > e.key ? _labels[e.key] : 'unknown',
        'confidence': e.value,
      });
    }
    return result;
  }

  Float32List _imageToByteList(img.Image image, int inputSize) {
    var convertedBytes = Float32List(1 * inputSize * inputSize);
    var buffer = Float32List.view(convertedBytes.buffer);
    int pixelIndex = 0;
    for (var i = 0; i < inputSize; i++) {
      for (var j = 0; j < inputSize; j++) {
        var pixel = image.getPixel(j, i);

        // 与原 tflite 插件一致：取单通道并归一化
        num temp = pixel.r;

        buffer[pixelIndex] = 1.0 * temp / 255;

        pixelIndex++;
      }
    }
    return convertedBytes;
  }

  void _close() {
    _isLoad = false;
    try {
      _interpreter?.close();
    } catch (e) {
      debugPrint('Tflite.close error: $e');
    }
    _interpreter = null;
  }
}
