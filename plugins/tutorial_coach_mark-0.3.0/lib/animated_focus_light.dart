import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:tutorial_coach_mark/light_paint.dart';
import 'package:tutorial_coach_mark/light_paint_rect.dart';
import 'package:tutorial_coach_mark/target_focus.dart';
import 'package:tutorial_coach_mark/target_position.dart';
import 'package:tutorial_coach_mark/util.dart';

enum ShapeLightFocus { Circle, RRect }

class AnimatedFocusLight extends StatefulWidget {
  final List<TargetFocus> targets;
  final Function(TargetFocus) focus;
  final Function(TargetFocus) clickTarget;
  final Function removeFocus;
  final Function() finish;
  final double paddingFocus;
  final Color colorShadow;
  final double opacityShadow;
  final Stream<void> streamTap;

  const AnimatedFocusLight({
    Key key,
    this.targets,
    this.focus,
    this.finish,
    this.removeFocus,
    this.clickTarget,
    this.paddingFocus = 10,
    this.colorShadow = Colors.black,
    this.opacityShadow = 0.8,
    this.streamTap,
  }) : super(key: key);

  @override
  _AnimatedFocusLightState createState() => _AnimatedFocusLightState();
}

class _AnimatedFocusLightState extends State<AnimatedFocusLight> with TickerProviderStateMixin {
  AnimationController _controller;
  CurvedAnimation _curvedAnimation;
  Offset positioned = Offset(0.0, 0.0);
  TargetPosition targetPosition;

  double sizeCircle = 100;
  int currentFocus = -1;
  bool finishFocus = false;
  bool initReverse = false;
  double progressAnimated = 0;

  Timer _timer;

  @override
  void initState() {
    _controller = AnimationController(vsync: this, duration: Duration(milliseconds: 600));
    _controller
      ..addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          setState(() {
            finishFocus = true;
          });
          widget?.focus(widget.targets[currentFocus]);
        }
        if (status == AnimationStatus.dismissed) {
          setState(() {
            finishFocus = false;
            initReverse = false;
          });
          _nextFocus();
        }

        if (status == AnimationStatus.reverse) {
          widget?.removeFocus();
        }
      });

    _curvedAnimation = CurvedAnimation(parent: _controller, curve: const ElasticOutCurve(2.0), reverseCurve: Curves.ease);

    WidgetsBinding.instance.addPostFrameCallback(_afterLayout);
    widget.streamTap.listen((_) {
      _tapHandler();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        onTap: currentFocus >= 0 && widget?.targets[currentFocus]?.fullScreenTap == true ? _tapHandler : null,
        child: AnimatedBuilder(
            animation: _controller,
            builder: (_, chuild) {
              progressAnimated = _curvedAnimation.value;
              return Container(
                width: double.maxFinite,
                height: double.maxFinite,
                child: currentFocus != -1
                    ? CustomPaint(
                        painter: widget?.targets[currentFocus]?.shape == ShapeLightFocus.RRect
                            ? LightPaintRect(
                                colorShadow: widget.colorShadow,
                                positioned: positioned,
                                progress: progressAnimated,
                                offset: widget.paddingFocus,
                                target: targetPosition,
                                radius: widget?.targets[currentFocus]?.radius,
                                opacityShadow: widget.opacityShadow,
                              )
                            : LightPaint(
                                progressAnimated,
                                positioned,
                                sizeCircle,
                                colorShadow: widget.colorShadow,
                                opacityShadow: widget.opacityShadow,
                              ),
                      )
                    : Container(),
              );
            }),
      ),
    );
  }

  void _tapHandler({bool auto = false}) {
    //最后一个的时候才播放reverse动画
    if (_timer != null && _timer.isActive) return;

    if (currentFocus > -1 && !auto) {
      widget?.clickTarget(widget.targets[currentFocus]);
    }

    if (currentFocus == widget.targets.length - 1) {
      setState(() {
        initReverse = true;
        if (initReverse) {
          setState(() {
            finishFocus = false;
          });
          _controller.reverse();
        }
      });
    } else {
      _timer = Timer(Duration(milliseconds: 50), () {
        widget?.removeFocus();
        _nextFocus();

        _timer = Timer(Duration(milliseconds: 250), () {
          widget?.focus(widget.targets[currentFocus]);

          _timer = Timer(Duration(milliseconds: 250), () {
            //最后一个不显示 自动点击
            if (widget.targets[currentFocus].identify == -1) {
              _tapHandler(auto: true);
            }
          });
        });
      });
    }
  }

  void _nextFocus() {
    if (currentFocus >= widget.targets.length - 1) {
      this._finish();
      return;
    }

    currentFocus++;

    var targetPosition = getTargetCurrent(widget.targets[currentFocus]);
    if (targetPosition == null) {
      this._finish();
      return;
    }

    setState(() {
      finishFocus = false;
      this.targetPosition = targetPosition;

      positioned = Offset(
        targetPosition.offset.dx + (targetPosition.size.width / 2),
        targetPosition.offset.dy + (targetPosition.size.height / 2),
      );

      if (targetPosition.size.height > targetPosition.size.width) {
        sizeCircle = targetPosition.size.height * 0.6 + widget.paddingFocus;
      } else {
        sizeCircle = targetPosition.size.width * 0.6 + widget.paddingFocus;
      }
    });

    if (widget.targets[currentFocus].keyTarget == null) {
      _controller.forward(from: 1.0);
    } else {
      _controller.forward();
    }
  }

  void _finish() {
    setState(() {
      currentFocus = -1;
    });

    widget.finish();
  }

  @override
  void dispose() {
    _controller.dispose();
    _timer?.cancel();
    super.dispose();
  }

  void _afterLayout(Duration timeStamp) {
    _nextFocus();
  }
}
