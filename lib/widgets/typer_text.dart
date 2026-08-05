import 'dart:async';

import 'package:flutter/material.dart';

/// 兼容替代已停止维护的 animated_text_kit 包中的 TyperAnimatedTextKit（打字机效果）
class TyperText extends StatefulWidget {
  const TyperText({
    Key? key,
    this.text,
    this.textStyle,
    this.textAlign,
    this.onFinished,
    this.speed = const Duration(milliseconds: 150),
    this.isRepeatingAnimation = false,
  }) : super(key: key);

  final List<String>? text;

  final TextStyle? textStyle;

  final TextAlign? textAlign;

  final VoidCallback? onFinished;

  final Duration speed;

  final bool isRepeatingAnimation;

  @override
  _TyperTextState createState() => _TyperTextState();
}

class _TyperTextState extends State<TyperText> {
late   Timer _timer;

  int _textIndex = 0;

  int _charIndex = 0;

  bool _finished = false;

  @override
  void initState() {
    super.initState();
    _start();
  }

  void _start() {
    _timer = Timer.periodic(widget.speed, (timer) {
      setState(() {
        _charIndex++;
        if (_charIndex > widget.text![_textIndex].length) {
          _textIndex++;
          _charIndex = 0;
          if (_textIndex >= widget.text!.length) {
            timer.cancel();
            if (widget.isRepeatingAnimation) {
              _textIndex = 0;
              _charIndex = 0;
              _start();
            } else if (!_finished) {
              _finished = true;
              widget.onFinished?.call();
            }
          }
        }
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.text == null || widget.text!.isEmpty) {
      return SizedBox.shrink();
    }
    String currentText = '';
    if (_textIndex < widget.text!.length) {
      currentText = widget.text![_textIndex].substring(0, _charIndex);
    } else {
      currentText = widget.text!.last;
    }
    return Text(
      currentText,
      textAlign: widget.textAlign,
      style: widget.textStyle,
    );
  }
}
