import 'dart:async';
import 'dart:io';

import 'package:bestBrain/dialog/loading_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'dart:ui' as ui;
import 'package:path_provider/path_provider.dart';
import 'dart:math';
import 'dart:typed_data';

import 'package:share_plus/share_plus.dart';
import 'package:image/image.dart' as img;

class ImageUtils {
  static Future<ui.Image> loadImage(var path, bool isUrl) async {
    ImageStream stream;
    if (isUrl) {
      stream = NetworkImage(path).resolve(ImageConfiguration.empty);
    } else {
      stream = AssetImage(path, bundle: rootBundle).resolve(ImageConfiguration());
    }
    Completer<ui.Image> completer = Completer<ui.Image>();
    void listener(ImageInfo frame, bool synchronousCall) {
      final ui.Image image = frame.image;
      completer.complete(image);
      stream.removeListener(ImageStreamListener(listener));
    }

    stream.addListener(ImageStreamListener(listener));
    return completer.future;
  }

  //assets  获取 ui.Image
  static Future<ui.Image> getImageAsset(String asset) async {
    ByteData data = await rootBundle.load(asset);
    ui.Codec codec = await ui.instantiateImageCodec(data.buffer.asUint8List());
    ui.FrameInfo fi = await codec.getNextFrame();
    return fi.image;
  }

  //file  获取 ui.Image
  static Future<ui.Image> getImageFile(File file) async {
    Uint8List list = await file.readAsBytes();
    ui.Codec codec = await ui.instantiateImageCodec(list);
    ui.FrameInfo fi = await codec.getNextFrame();
    return fi.image;
  }

  //Uint8List  获取 ui.Image
  static Future<ui.Image> getImageBytes(Uint8List bytes) async {
    ui.Codec codec = await ui.instantiateImageCodec(bytes);
    ui.FrameInfo fi = await codec.getNextFrame();
    return fi.image;
  }

  static Future<File> saveImage(ui.Image image, {directory = "", name = 'tmp_save.jpg'}) async {
    Directory tempDir = await getTemporaryDirectory();
    var path = tempDir.path + directory;
    var isDirExist = await Directory(path).exists();
    if (!isDirExist) {
      Directory(path).create();
    }
    File saveFile = File(path + '/$name');

    ByteData byteData = (await image.toByteData(format: ui.ImageByteFormat.png))!;
    Uint8List bytes = byteData.buffer.asUint8List();

    return saveFile.writeAsBytes(bytes);
  }

  static Future<File> saveImageBytes(Uint8List bytes, {name = 'tmp_save.jpg'}) async {
    Directory tempDir = await getTemporaryDirectory();
    File saveFile = File(tempDir.path + '/$name');
    return saveFile.writeAsBytes(bytes);
  }

  ///对图片重定义宽高尺寸[dstWidth],[dstHeight]
  static Future<ui.Image> imageResize(ui.Image image, int imageSize) {
    double scale = imageSize / image.width;
    double targetWidth = image.width * scale;
    double targetHeight = image.height * scale;
    var recorder = ui.PictureRecorder(); //使用PictureRecorder对图片进行录制
    Paint paint = Paint();
    Canvas canvas = Canvas(recorder);
    double srcWidth = image.width.toDouble();
    double srcHeight = image.height.toDouble();
    canvas.drawImageRect(
        image, //使用drawImageRect对图片进行定尺寸填充
        Rect.fromLTWH(0, 0, srcWidth, srcHeight),
        Rect.fromLTWH(0, 0, targetWidth, targetHeight),
        paint);
    return recorder.endRecording().toImage(targetWidth.toInt(), targetHeight.toInt()); //返回图片
  }

  //把图片转成1：1
  static Future<ui.Image> image2square(ui.Image image, int imageSize) async {
    Rect srcRect = Rect.fromLTWH(0, 0, image.width.toDouble(), image.height.toDouble());
    double scale = imageSize / max(image.width, image.height);
    double targetWidget = image.width * scale;
    double targetHeight = image.height * scale;
    double maxValue = max(targetWidget, targetHeight);
    double offsetX = (maxValue - image.width * scale) / 2;
    double offsetY = (maxValue - image.height * scale) / 2;
    Rect dstRect = Rect.fromLTWH(offsetX, offsetY, targetWidget, targetHeight);

    ui.PictureRecorder recorder = ui.PictureRecorder();
    Canvas canvas = Canvas(recorder);
    canvas.drawImageRect(image, srcRect, dstRect, Paint());

    return await recorder.endRecording().toImage(imageSize, imageSize);
  }

  //从1：1的图，扣出原始比例  ratio = width/height
  static Future<ui.Image> square2image(ui.Image image, double ratio) async {
    double srcRatio = image.width / image.height;

    double dstWidth, dstHeight;

    if (srcRatio > ratio) {
      dstWidth = image.height * ratio;
      dstHeight = image.height.toDouble();
    } else {
      dstWidth = image.width.toDouble();
      dstHeight = image.width / ratio;
    }

    double offsetX = (image.width - dstWidth) / 2;
    double offsetY = (image.height - dstHeight) / 2;

    ui.PictureRecorder recorder = ui.PictureRecorder();
    Canvas canvas = Canvas(recorder);
    canvas.translate(-offsetX, -offsetY);
    canvas.drawImage(image, Offset.zero, Paint());

    return await recorder.endRecording().toImage(dstWidth.toInt(), dstHeight.toInt());
  }

  static Future<ui.Image> rotatedImage({ui.Image? image, double? angle})async {
    var pictureRecorder = ui.PictureRecorder();
    Canvas canvas = Canvas(pictureRecorder);

    final double r = sqrt(image!.width * image!.width + image!.height * image!.height) / 2;
    final alpha = atan(image!.height / image!.width);
    final beta = alpha + angle!;
    final shiftY = r * sin(beta);
    final shiftX = r * cos(beta);
    final translateX = image!.width / 2 - shiftX;
    final translateY = image!.height / 2 - shiftY;
    canvas.translate(translateX, translateY);
    canvas.rotate(angle!);
    canvas.drawImage(image, Offset.zero, Paint());

    return await pictureRecorder.endRecording().toImage(image!.width, image!.height);
  }

  static Future shareImage(BuildContext context,GlobalKey repaintKey) async {
    showLoadingDialog(context);
    RenderRepaintBoundary boundary = repaintKey.currentContext!.findRenderObject() as RenderRepaintBoundary;
    var image = await boundary.toImage(pixelRatio: ui.window.devicePixelRatio);

    var byteData = await image.toByteData(format: ui.ImageByteFormat.png);
    final tempDir = await getTemporaryDirectory();
    final file = await new File('${tempDir.path}/brain_draw_level.png').create();
    await file.writeAsBytes(byteData!.buffer.asUint8List());
    await Share.shareXFiles([XFile(file.path)], text: "share image");
    Navigator.of(context).pop();
  }

  static Future<img.Image> decodeAssetImage(String asset) async {
    ByteData data = await rootBundle.load(asset);
    return img.decodePng(data.buffer.asUint8List())!;
  }

  ///获取像素值
  static Future<List<List<int>>> getPixes(img.Image image, {ui.Rect? rect}) async {
    var pixels = <List<int>>[];
    final int left = rect?.left?.toInt() ?? 0;
    final int width = rect?.width?.toInt() ?? image.width;
    final int top = rect?.top?.toInt() ?? 0;
    final int height = rect?.height?.toInt() ?? image.height;

    for (var i = top; i < top + height; i++) {
      var row = <int>[];
      for (var j = left; j < left + width; j++) {
        row.add(image.getPixel(j, i).a.toInt());
      }
      pixels.add(row);
    }
    return pixels;
  }

}
