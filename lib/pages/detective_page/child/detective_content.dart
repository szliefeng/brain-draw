import 'package:bestBrain/model/provider/detective_anim_model.dart';
import 'package:bestBrain/model/provider/detective_model.dart';
import 'package:bestBrain/pages/detective_page/child/detective_paint_board/hand_outside.dart';
import 'package:bestBrain/pages/detective_page/child/people_arrest.dart';
import 'package:flutter/material.dart';
import 'package:flutter_device_type/flutter_device_type.dart';
import 'package:provider/provider.dart';
import 'package:tuple/tuple.dart';

import 'detective_bg.dart';
import 'detective_paint_board/detective_paint_board.dart';
import 'people_list_container.dart';

class DetectiveContent extends StatefulWidget {
  @override
  _DetectiveContentState createState() => _DetectiveContentState();
}

class _DetectiveContentState extends State<DetectiveContent> with TickerProviderStateMixin {
  AnimationController _moveDownController;
  AnimationController _moveOutController;
  AnimationController _moveInController;

  @override
  void initState() {
    super.initState();
    _moveDownController = AnimationController(vsync: this);
    _moveOutController = AnimationController(vsync: this);
    _moveInController = AnimationController(vsync: this);
  }

  @override
  void dispose() {
    _moveDownController?.dispose();
    _moveOutController?.dispose();
    _moveInController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Provider.of<DetectiveModel>(context, listen: false);
    var animModel = Provider.of<DetectiveAnimModel>(context, listen: false)..setAnimController(_moveDownController, _moveOutController, _moveInController);

    return Selector<DetectiveAnimModel, Tuple5>(
      builder: (_, tuple, child) {
        var offsetAnim = tuple.item1;
        var scaleAnim = tuple.item2;
        var offsetPeopleAnim = tuple.item3;
        var opacityHandAnim = tuple.item4;
        var scalePeopleAnim = tuple.item5;

        return Stack(
          children: <Widget>[
            DetectiveBg(),
            //选人
            Column(
              children: <Widget>[
                Expanded(
                  child: AnimatedBuilder(
                    animation: offsetPeopleAnim ?? _moveDownController,
                    builder: (_, child) => Transform.translate(
                      offset: offsetPeopleAnim?.value ?? Offset.zero,
                      child: Transform.scale(
                        scale: scalePeopleAnim?.value ?? 1.0,
                        child: child,
                      ),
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
              animation: offsetAnim ?? _moveDownController,
              builder: (_, child) => Transform.translate(
                offset: offsetAnim?.value ?? Offset.zero,
                child: Transform.scale(
                  scale: scaleAnim?.value ?? 1.0,
                  alignment: Alignment.topCenter,
                  child: HandOutside(
                    child: child,
                    animation: opacityHandAnim,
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
        );
      },
      selector: (_, model) => Tuple5(model.offsetAnim, model.scaleAnim, model.offsetPeopleAnim, model.opacityHandAnim, model.scalePeopleAnim),
      child: DetectivePaintBoard(
        key: animModel.paintBoardKey,
      ),
    );
  }
}
