import 'package:bestBrain/model/provider/detective_model.dart';
import 'package:bestBrain/widgets/game_pen.dart';
import 'package:flutter/material.dart';
import 'package:bestBrain/utils/hex_color.dart';
import 'package:provider/provider.dart';

import 'child/complete/complete_container.dart';
import 'child/detective_content.dart';
import 'child/detective_top.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DetectivePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var model = Provider.of<DetectiveModel>(context, listen: false)..setContext(context);
    return WillPopScope(
        child: GamePen(
          child: Scaffold(
            backgroundColor: HexColor('#EDEDED'),
            resizeToAvoidBottomInset: false,
            body: SafeArea(
              bottom: false,
              child: Stack(
                fit: StackFit.expand,
                children: <Widget>[
                  Padding(
                    padding: EdgeInsets.only(top: 86.w),
                    child: DetectiveContent(),
                  ),
                  DetectiveTop(),
                  CompleteContainer(),
                ],
              ),
            ),
          ),
        ),
        onWillPop: () async {
          model.logic.onHome();
          return false;
        });
  }
}
