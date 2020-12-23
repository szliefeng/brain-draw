import 'package:bestBrain/model/provider/color_paint_board.dart';
import 'package:bestBrain/model/provider/detective_paint_board_model.dart';
import 'package:bestBrain/pages/detective_page/child/detective_paint_board/artboard_clip.dart';
import 'package:bestBrain/widgets/tmp_admob_banner.dart';
import 'package:bestBrain/widgets/tmp_safe_bottom.dart';
import 'package:flutter/material.dart';
import 'package:flutter_device_type/flutter_device_type.dart';
import 'package:native_color/native_color.dart';
import 'package:provider/provider.dart';

import 'bottom_tool.dart';
import 'center_paint_board.dart';
import 'top_tool.dart';
import 'package:flutter_screenutil/size_extension.dart';

class DetectivePaintBoard extends StatelessWidget {
  DetectivePaintBoard({Key key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ColorPaintBoardModel()),
      ],
      child: _DetectivePaintBoard(),
    );
  }
}

class _DetectivePaintBoard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    Provider.of<DetectivePaintBoardModel>(context, listen: false).setContext(context);

    return Container(
      decoration: BoxDecoration(
        color: HexColor('#92A0C0'),
        border: Border.all(width: 2.w),
      ),
      child: Column(
        children: <Widget>[
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(left: 15.w, right: 15.w, top: 15.w),
              child: Stack(
                children: <Widget>[
                  CenterPaintBoard(),
                  TopTool(),
                  Align(
                    alignment: Alignment.topCenter,
                    child: Transform.translate(
                      offset: Offset(0, -(15 + 20.0 + 2).w),
                      child: ArtboardClip(),
                    ),
                  ),
                ],
              ),
            ),
          ),
          BottomTool(),
          TmpAdMobBanner(alwaysShow: true),
          TmpSafeBottom(),
        ],
      ),
    );
  }
}
