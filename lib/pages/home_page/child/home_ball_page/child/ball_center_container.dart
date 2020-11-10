import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/provider/home_ball_model.dart';
import 'package:bestBrain/widgets/dot_indicator.dart';
import 'package:bestBrain/widgets/clipper_shape_border.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'ball_page_view.dart';
import 'ball_title.dart';
import 'package:flutter_screenutil/size_extension.dart';
import 'package:bestBrain/utils/tablet_size_extension.dart';

const String _bgPath =
    "M41.4729,2.3687 L216.7379,2.3687 C241.8079,2.3687 280.7709,5.6127 310.5569,5.6127 C384.5559,5.6127 456.2999,2.3687 516.2869,2.3687 L601.5959,2.3687 C626.8669,-0.8533 637.3259,17.6177 637.3259,36.4277 C637.3259,36.4277 641.8729,93.5537 637.3259,134.6087 C631.7259,197.3467 639.5919,262.4087 637.3259,293.1237 C637.7579,352.2957 629.6259,490.7537 637.3259,555.6167 C637.2809,662.9417 637.3259,662.0977 637.3259,662.0977 C637.3259,680.9077 621.3259,696.1567 601.5959,696.1567 C601.5959,696.1567 501.6459,702.6667 385.2109,693.2657 C283.5789,687.1927 190.3239,692.7397 162.0849,696.1567 C101.8749,703.4407 41.4729,696.1567 41.4729,696.1567 C21.7399,696.1567 5.7429,680.9087 5.7429,662.0977 C5.7429,662.0977 -0.4801,651.9297 5.8209,538.8667 C13.4639,504.1497 6.6369,204.0277 5.7429,185.4787 C4.0429,150.2787 5.8209,122.1547 5.8209,95.8787 C5.8209,69.6027 5.7429,36.4277 5.7429,36.4277 C5.7429,17.6177 21.7399,2.3687 41.4729,2.3687";

class BallCenterContainer extends StatefulWidget {
  @override
  _BallCenterContainerState createState() => _BallCenterContainerState();
}

class _BallCenterContainerState extends State<BallCenterContainer> {
  PageController _controller;
  HomeBallModel _homeBallModel;

  @override
  void initState() {
    super.initState();
    _controller = PageController();

    _homeBallModel = Provider.of<HomeBallModel>(context, listen: false)..setPageController(_controller);
  }

  @override
  void dispose() {
    _controller?.dispose();
    _homeBallModel.setPageController(null);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 22),
      constraints: BoxConstraints(maxWidth: 316.w * 1.5, maxHeight: 348.w * 1.5),
      margin: EdgeInsets.only(top: 74.5),
      child: AspectRatio(
        aspectRatio: 316 / 348,
        child: Stack(
          children: <Widget>[
            Material(
              color: Colors.white,
              shape: ClipperShapeBorder(_bgPath, Size(645, 706), borderWidth: 4),
              clipBehavior: Clip.antiAlias,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  BallPageView(
                    controller: _controller,
                  ),
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Container(
                      height: 49.5,
                      alignment: Alignment(0.0, -0.4),
                      child: DotIndicator(
                        controller: _controller,
                        itemCount: (gameBallList.length / 9).ceil(),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Align(
              alignment: Alignment.topCenter,
              child: Transform.translate(
                offset: Offset(0, -74.5.w),
                child: BallTitle(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
