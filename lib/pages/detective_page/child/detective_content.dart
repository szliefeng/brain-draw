import 'package:bestBrain/model/provider/detective_model.dart';
import 'package:bestBrain/pages/detective_page/child/detective_paint_board/hand_outside.dart';
import 'package:bestBrain/pages/detective_page/child/people_arrest.dart';
import 'package:flutter/material.dart';
import 'package:flutter_device_type/flutter_device_type.dart';
import 'package:flutter_sequence_animation/flutter_sequence_animation.dart';
import 'package:native_color/native_color.dart';
import 'package:provider/provider.dart';
import 'package:tuple/tuple.dart';

import 'detective_paint_board/detective_paint_board.dart';
import 'people_list_container.dart';

class DetectiveContent extends StatefulWidget {
  @override
  _DetectiveContentState createState() => _DetectiveContentState();
}

class _DetectiveContentState extends State<DetectiveContent> with SingleTickerProviderStateMixin {
  AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this);
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var model = Provider.of<DetectiveModel>(context, listen: false)..setAnimController(_controller);

    return Selector<DetectiveModel, SequenceAnimation>(
      builder: (_, sequenceAnimation, child) => Stack(
        key: model.contentKey,
        children: <Widget>[
          //选人
          Column(
            children: <Widget>[
              Expanded(
                child: AnimatedBuilder(
                  animation: _controller,
                  builder: (_, child) => Transform.translate(
                    offset: sequenceAnimation == null ? Offset.zero : sequenceAnimation['offset_people'].value,
                    child: child,
                  ),
                  child: PeopleListContainer(),
                ),
              ),
              Container(height: Device.get().isTablet ? 100 : 50),
              Container(height: MediaQuery.of(context).padding.bottom),
            ],
          ),
          //画板
          AnimatedBuilder(
            animation: _controller,
            builder: (_, child) => Transform.translate(
              offset: sequenceAnimation == null ? Offset.zero : sequenceAnimation['offset'].value,
              child: Transform.scale(
                scale: sequenceAnimation == null ? 1.0 : sequenceAnimation['scale'].value,
                alignment: Alignment.topCenter,
                child: HandOutside(
                  child: child,
                  animation: sequenceAnimation == null ? null : sequenceAnimation['opacity_hand'],
                ),
              ),
            ),
            child: child,
          ),
          //逮捕按钮
          Column(
            children: <Widget>[
              Expanded(
                child: Center(
                  child: Transform.translate(
                    offset: Offset(0, -15),
                    child: PeopleArrest(),
                  ),
                ),
              ),
              Container(height: Device.get().isTablet ? 100 : 50),
              Container(height: MediaQuery.of(context).padding.bottom),
            ],
          ),
        ],
      ),
      selector: (_, model) => model.sequenceAnimation,
      child: DetectivePaintBoard(),
    );
  }
}
