import 'package:bestBrain/model/bean/brush_bean.dart';
import 'package:bestBrain/model/provider/paint_board_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class GamePenAnimationWidget extends StatefulWidget {
  @override
  _GamePenAnimationWidgetState createState() => _GamePenAnimationWidgetState();
}

class _GamePenAnimationWidgetState extends State<GamePenAnimationWidget> {
  Future<BrushBean> _getBrush() async {
    var spUtil = await SpUtil.instance;
    var brushName = spUtil.getString(SharedPreferencesKeys.brushName) ?? "brush_1";
    var brushBean;
       brushBean = brushList.firstWhere((element) => element.brushName == brushName, orElse: () => brushList[0]);
    return brushBean;
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
        future: _getBrush(),
        initialData: brushList[0],
        builder: (context, data) => Visibility(
              visible: data.data != null,
              child: _BrushWidget(data.data),
            ));
  }
}

class _BrushWidget extends StatefulWidget {
  final BrushBean brushBean;

  const _BrushWidget(this.brushBean);

  @override
  __BrushWidgetState createState() => __BrushWidgetState();
}

class __BrushWidgetState extends State<_BrushWidget> with SingleTickerProviderStateMixin {
  AnimationController _controller;

  Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: Duration(milliseconds: 550));
    _animation = Tween(begin: 0.03, end: 1 / 12).animate(_controller);
    _controller.repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<PaintBoardModel>(
        builder: (context, model, child) => Positioned(
              left: model.lastOffset.dx - widget.brushBean.width / 2,
              top: model.lastOffset.dy - widget.brushBean.height,
              child: Visibility(
                visible: model.device == null ? false : true,
                child: RotationTransition(
                    alignment: Alignment.bottomCenter,
                    turns: _animation,
                    child: Image.asset(widget.brushBean.brushPic,
                        width: widget.brushBean.width.toDouble(), height: widget.brushBean.height.toDouble())),
              ),
            ));
  }
}
