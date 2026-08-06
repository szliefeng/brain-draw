import 'dart:ui';

import 'package:bestBrain/model/bean/people_svg_path.dart';
import 'package:bestBrain/model/provider/people_choose_model.dart';
import 'package:bestBrain/widgets/svg_people_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sequence_animation/flutter_sequence_animation.dart';
import 'package:provider/provider.dart';
import 'package:tuple/tuple.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PeopleItem extends StatefulWidget {
  final int index;
  final PeopleSvgPath peopleSvgPath;

  PeopleItem(this.index, this.peopleSvgPath, {Key? key}) : super(key: key);

  @override
  _PeopleItemState createState() => _PeopleItemState();
}

class _PeopleItemState extends State<PeopleItem> with TickerProviderStateMixin {
late   AnimationController _controller;
late   AnimationController _scaleController;
late   AnimationController _moveController;
late   PeopleChooseModel model;

late   Animation<Offset> offsetAnim;
late   Animation scaleAnim;

  GlobalKey key = GlobalKey();

  @override
  void initState() {
    super.initState();
    _scaleController = AnimationController(vsync: this);

    var sequenceAnimation = SequenceAnimationBuilder()
        .addAnimatable(
          animatable: Tween<double>(begin: 1.0, end: 1.4),
          from: Duration.zero,
          to: const Duration(milliseconds: 500),
          tag: 'scale',
          curve: Curves.ease,
        )
        .animate(_scaleController);

    scaleAnim = sequenceAnimation['scale'];

    model = Provider.of<PeopleChooseModel>(context, listen: false);
    model.updateItemControllerMap(widget.index, PeopleItemController(_scaleController, startMoveOutAnim));

    if (model.chooseIndex == widget.index) {
      _scaleController.forward(from: 1.0);
    }

    _controller = _scaleController;
  }

  void startMoveOutAnim() {
    _moveController = AnimationController(vsync: this);

    RenderBox renderBox = key.currentContext!.findRenderObject() as RenderBox;
    var currentX = renderBox.localToGlobal(Offset.zero).dx;
    var width = renderBox.size.width;
    var screenWidth = MediaQueryData.fromWindow(window).size.width;

    var targetX;

    if (currentX < screenWidth / 2) {
      targetX = -width;
    } else {
      targetX = screenWidth;
    }

    var moveX = targetX - currentX;
    int time = moveX.abs().toInt() * 5;

    var sequenceAnimation = SequenceAnimationBuilder()
        .addAnimatable(
          animatable: Tween<Offset>(begin: Offset.zero, end: Offset(moveX, 0)),
          from: Duration.zero,
          to: Duration(milliseconds: time),
          tag: 'offset',
        )
        .animate(_moveController);

    offsetAnim = sequenceAnimation['offset'] as Animation<Offset>;

    _moveController.forward();

    _controller = _moveController;

    setState(() {});
  }

  @override
  void dispose() {
    _scaleController?.dispose();
    _moveController?.dispose();
    model?.removeItemControllerMap(widget.index);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Expanded(
          child: InkWell(
            key: key,
            onTap: () => Provider.of<PeopleChooseModel>(context, listen: false).logic.choosePeople(key, widget.index, _scaleController),
            splashColor: Colors.transparent,
            highlightColor: Colors.transparent,
            child: Container(
              width: 179.w,
              alignment: Alignment.bottomCenter,
              padding: EdgeInsets.symmetric(horizontal: 27.w),
              child: AnimatedBuilder(
                animation: _controller,
                builder: (_, child) => Transform.translate(
                  offset: offsetAnim?.value ?? Offset.zero,
                  child: Transform.scale(
                    scale: scaleAnim?.value ?? 1.0,
                    child: child,
                  ),
                ),
                child: _peopleImage(),
              ),
            ),
          ),
        ),
        Expanded(child: Container()),
      ],
    );
  }

  Widget _peopleImage() {
    return Transform.translate(
      offset: Offset(-6.w, 0),
      child: Selector<PeopleChooseModel, Tuple3>(
        builder: (_, tuple, child) {
          var chooseIndex = tuple.item1;
          var changeFace = tuple.item2;
          var answerIndex = tuple.item3;

          Future<String> svgFuture;
          if (!changeFace || widget.index != chooseIndex) {
            svgFuture = widget.peopleSvgPath.getNormalSvg();
          } else if (chooseIndex == answerIndex - 1) {
            svgFuture = widget.peopleSvgPath.getArrestSvg();
          } else {
            svgFuture = widget.peopleSvgPath.getWrongedSvg();
          }

          return Hero(
            tag: 'tag_${widget.index}',
            child: SvgPeopleImage(
              svgFuture,
              width: 125.w,
              alignment: Alignment.bottomCenter,
              fit: BoxFit.fitWidth,
            ),
          );
        },
        selector: (_, model) => Tuple3(model.chooseIndex, model.changeFace, model.answerIndex),
      ),
    );
  }
}
