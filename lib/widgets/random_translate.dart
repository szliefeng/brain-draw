import 'package:bestBrain/model/provider/random_translate_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class RandomTranslate extends StatelessWidget {
  final Widget child;

  RandomTranslate({required this.child});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => RandomTranslateModel()),
      ],
      child: _RandomTranslate(child: child),
    );
  }
}

class _RandomTranslate extends StatefulWidget {
  final Widget child;

  _RandomTranslate({required this.child});

  @override
  __RandomTranslateState createState() => __RandomTranslateState();
}

class __RandomTranslateState extends State<_RandomTranslate> with SingleTickerProviderStateMixin {
late   AnimationController _controller;
late   RandomTranslateModel _model;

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
    var model = Provider.of<RandomTranslateModel>(context, listen: false)..setContext(context, controller: _controller);

    return AnimatedBuilder(
      animation: _controller,
      builder: (_, child) => Transform.translate(
        offset: model.offsetAnimation?.value ?? Offset.zero,
        child: child,
      ),
      child: widget.child,
    );
  }
}
