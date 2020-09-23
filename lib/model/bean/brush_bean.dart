import 'dart:collection';

import 'package:bestBrain/r.dart';

class BrushBean {
  ///表示笔刷图片
  final String brushPic;

  final int width;

  final int height;

  final String brushName;

  BrushBean({this.brushPic, this.width, this.height, this.brushName});
}

class LevelBrushBean extends BrushBean {
  final int level;

  LevelBrushBean({String brushName, String brushPic, int width, int height, this.level})
      : super(brushName: brushName, brushPic: brushPic, width: width, height: height);
}

final UnmodifiableListView<BrushBean> brushList = UnmodifiableListView<BrushBean>([
  BrushBean(brushName: "brush_1", brushPic: R.assetsImagesBrush1, width: 46, height: 224),
  BrushBean(brushName: "brush_2", brushPic: R.assetsImagesBrush2, width: 58, height: 286),
  BrushBean(brushName: "brush_3", brushPic: R.assetsImagesBrush3, width: 50, height: 262),
  LevelBrushBean(brushName: "brush_4", brushPic: R.assetsImagesBrush4, width: 55, height: 261, level: 30),
  BrushBean(brushName: "brush_5", brushPic: R.assetsImagesBrush5, width: 55, height: 261),
  LevelBrushBean(brushName: "brush_6", brushPic: R.assetsImagesBrush6, width: 65, height: 271, level: 55),
  BrushBean(brushName: "brush_7", brushPic: R.assetsImagesBrush7, width: 54, height: 259),
  LevelBrushBean(brushName: "brush_8", brushPic: R.assetsImagesBrush8, width: 56, height: 266, level: 70),
  BrushBean(brushName: "brush_9", brushPic: R.assetsImagesBrush9, width: 57, height: 261),
]);
