import 'dart:collection';

import 'package:bestBrain/r.dart';

enum BrushStatus {
  ///解锁
  unLock,

  ///装备
  equipment,

  ///未解锁
  lock,
}

///普通笔刷
class BrushBean {
  ///表示笔刷图片
  final String? brushPic;

  final int? width;

  final int? height;

  final String? brushName;

  BrushBean({this.brushPic, this.width, this.height, this.brushName});
}

///激励视频笔刷
class VideoBrushBean extends BrushBean {
  int videoCount;

  VideoBrushBean({String? brushName, String? brushPic, int? width, int? height, this.videoCount = 1})
      : super(brushName: brushName, brushPic: brushPic, width: width, height: height);
}

///等级笔刷
class LevelBrushBean extends BrushBean {
  final int? level;

  LevelBrushBean({String? brushName, String? brushPic, int? width, int? height, this.level})
      : super(brushName: brushName, brushPic: brushPic, width: width, height: height);
}

final UnmodifiableListView<BrushBean> brushList = UnmodifiableListView<BrushBean>([
  VideoBrushBean(brushName: "brush_1", brushPic: R.assetsImagesBrush1, width: 46, height: 224, videoCount: 0),
  VideoBrushBean(brushName: "brush_9", brushPic: R.assetsImagesBrush9, width: 57, height: 261),
  VideoBrushBean(brushName: "brush_3", brushPic: R.assetsImagesBrush3, width: 50, height: 262),
  VideoBrushBean(brushName: "brush_8", brushPic: R.assetsImagesBrush8, width: 56, height: 266),
  VideoBrushBean(brushName: "brush_4", brushPic: R.assetsImagesBrush4, width: 55, height: 261),
  VideoBrushBean(brushName: "brush_5", brushPic: R.assetsImagesBrush5, width: 55, height: 261),
  VideoBrushBean(brushName: "brush_2", brushPic: R.assetsImagesBrush2, width: 58, height: 286),
  VideoBrushBean(brushName: "brush_7", brushPic: R.assetsImagesBrush7, width: 54, height: 259),
  VideoBrushBean(brushName: "brush_6", brushPic: R.assetsImagesBrush6, width: 65, height: 271),
]);
