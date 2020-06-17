import 'package:flutter/cupertino.dart';
import 'package:path_drawing/path_drawing.dart';

class ClipperPath extends CustomClipper<Path> {
  final Path p;

  ///原路径所在的图片的大小
  final Size originSize;

  ClipperPath(String path, this.originSize) : p = parseSvgPathData(path);

  @override
  Path getClip(Size size) {
    var matrix4 = Matrix4.identity();
    matrix4.scale(size.width / originSize.width, size.height / originSize.height);
    var transform = p.transform(matrix4.storage);
    return transform;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) {
    return true;
  }
}
