import 'package:bestBrain/model/provider/people_choose_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sequence_animation/flutter_sequence_animation.dart';
import 'package:provider/provider.dart';

class PeopleItem extends StatefulWidget {
  final int index;
  final String image;

  PeopleItem(this.index, this.image, {Key key}) : super(key: key);

  @override
  _PeopleItemState createState() => _PeopleItemState();
}

class _PeopleItemState extends State<PeopleItem> with SingleTickerProviderStateMixin {
  AnimationController _controller;
  SequenceAnimation _sequenceAnimation;
  PeopleChooseModel model;

  GlobalKey key = GlobalKey();

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this);

    _sequenceAnimation = SequenceAnimationBuilder()
        .addAnimatable(
          animatable: Tween<double>(begin: 1.0, end: 1.5),
          from: Duration.zero,
          to: const Duration(milliseconds: 500),
          tag: 'scale',
          curve: Curves.ease,
        )
        .animate(_controller);

    model = Provider.of<PeopleChooseModel>(context, listen: false);
    model.updateItemAnimControllerMap(widget.index, _controller);

    if (model.chooseIndex == widget.index) {
      _controller.forward(from: 1.0);
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    model.updateItemAnimControllerMap(widget.index, null);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Expanded(
          child: InkWell(
            key: key,
            onTap: () => Provider.of<PeopleChooseModel>(context, listen: false).logic.choosePeople(key, widget.index, _controller),
            splashColor: Colors.transparent,
            highlightColor: Colors.transparent,
            child: Container(
              width: 160,
              alignment: Alignment.bottomCenter,
              child: AnimatedBuilder(
                animation: _controller,
                builder: (_, child) => Transform.scale(
                  scale: _sequenceAnimation['scale'].value,
                  child: child,
                ),
                child: Image.asset(widget.image, width: 106),
              ),
            ),
          ),
        ),
        Expanded(child: Container()),
      ],
    );
  }
}
