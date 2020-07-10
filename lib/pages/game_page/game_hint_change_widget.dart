import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:bestBrain/widgets/stroke_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class GameHintSlideWidget extends StatefulWidget {
  @override
  _GameHintSlideWidgetState createState() => _GameHintSlideWidgetState();
}

class _GameHintSlideWidgetState extends State<GameHintSlideWidget> with SingleTickerProviderStateMixin {
  AnimationController _controller;

  Animation _slideAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: Duration(milliseconds: 720));
    _slideAnimation = Tween<Offset>(begin: Offset.zero, end: Offset(0.0, -2.0)).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    debugPrint("ssss");
    _controller.forward(from: 0.0);

    return SlideTransition(
      position: _slideAnimation,
      child: GameHintChangeWidget(),
    );
  }
}

class GameHintChangeWidget extends StatefulWidget {
  @override
  _GameHintChangeWidgetState createState() => _GameHintChangeWidgetState();
}

class _GameHintChangeWidgetState extends State<GameHintChangeWidget> with SingleTickerProviderStateMixin {
  AnimationController _controller;

  Animation _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: Duration(milliseconds: 2400));

    final sequenceItems = <TweenSequenceItem<double>>[];
    sequenceItems.add(TweenSequenceItem(tween: Tween<double>(begin: 0.0, end: 1.0), weight: 0.3));
    sequenceItems.add(TweenSequenceItem(tween: Tween<double>(begin: 1.0, end: 1.0), weight: 0.4));
    sequenceItems.add(TweenSequenceItem(tween: Tween<double>(begin: 1.0, end: 0.0), weight: 0.2));

    _fadeAnimation = TweenSequence<double>(sequenceItems).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    debugPrint("dddd ${Provider.of<GlobalModel>(context, listen: false).tipChangeStr}");
    _controller.forward(from: 0.0);
    return FadeTransition(
      opacity: _fadeAnimation,
      child: Container(
        width: 79,
        alignment: Alignment.center,
        child: StrokeTextWidget(
          text: Provider.of<GlobalModel>(context, listen: false).tipChangeStr,
          fontSize: 20,
          fontFamily: "baloob",
          firstColor: Colors.black,
          secondColor: Colors.amberAccent,
        ),
      ),
    );
  }
}
