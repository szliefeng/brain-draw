import 'dart:ui';

import 'package:bestBrain/model/provider/people_choose_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sequence_animation/flutter_sequence_animation.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

class PeopleItem extends StatefulWidget {
  final int index;
  final String peopleSvgPath;

  PeopleItem(this.index, this.peopleSvgPath, {Key key}) : super(key: key);

  @override
  _PeopleItemState createState() => _PeopleItemState();
}

class _PeopleItemState extends State<PeopleItem> with TickerProviderStateMixin {
  AnimationController _controller;
  AnimationController _scaleController;
  AnimationController _moveController;
  PeopleChooseModel model;

  Animation<Offset> offsetAnim;
  Animation scaleAnim;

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

    RenderBox renderBox = key.currentContext.findRenderObject();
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

    offsetAnim = sequenceAnimation['offset'];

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
              width: 179,
              alignment: Alignment.bottomCenter,
              padding: EdgeInsets.symmetric(horizontal: 27),
              child: AspectRatio(
                aspectRatio: 125 / 326,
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
        ),
        Expanded(child: Container()),
      ],
    );
  }

  Widget _peopleImage() {
    return Transform.translate(
      offset: Offset(-6, 0),
      child: Hero(
        tag: 'tag_${widget.index}',
        child: SvgPicture.asset(
          widget.peopleSvgPath,
          width: 125,
          alignment: Alignment.bottomCenter,
          fit: BoxFit.fitWidth,
        ),
      ),
    );
  }
}
