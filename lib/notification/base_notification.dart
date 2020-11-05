import 'dart:async';

import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/utils/feedback_util.dart';
import 'package:flutter/material.dart';

typedef OnTapNotification = void Function(BuildContext context);
typedef NotificationBuilder = Widget Function(BuildContext context, Widget onTapWidget);

void showNotification(
  BuildContext context, {
  @required String umengKey,
  @required Map<String, String> umengMap,
  @required Widget onTapChild,
  @required NotificationBuilder builder,
  @required OnTapNotification onTapNotification,
  Duration duration = const Duration(seconds: 5),
}) {
  if (umengKey != null) umengEvent(name: 'show_$umengKey\_notification', map: umengMap);

  OverlayEntry _overlayEntry;

  _overlayEntry = OverlayEntry(
    builder: (_) => Align(
      alignment: Alignment.topCenter,
      child: _NotificationAnim(
        onTapChild: onTapChild,
        builder: builder,
        onTapNotification: (ctx) {
          if (umengKey != null) umengEvent(name: 'notification_$umengKey\_click', map: umengMap);
          onTapNotification?.call(ctx);
        },
        onDismiss: () => _overlayEntry?.remove(),
        duration: duration,
      ),
    ),
  );

  Overlay.of(context).insert(_overlayEntry);
}

class _NotificationAnim extends StatefulWidget {
  final Widget onTapChild;
  final NotificationBuilder builder;
  final OnTapNotification onTapNotification;
  final VoidCallback onDismiss;
  final Duration duration;

  _NotificationAnim({
    @required this.onTapChild,
    @required this.builder,
    this.onTapNotification,
    this.onDismiss,
    this.duration = const Duration(seconds: 5),
  });

  @override
  __NotificationAnimState createState() => __NotificationAnimState();
}

class __NotificationAnimState extends State<_NotificationAnim> with SingleTickerProviderStateMixin {
  AnimationController _controller;
  Animation<Offset> _animation;
  Timer _timer;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 800), reverseDuration: const Duration(milliseconds: 250));
    _animation = CurvedAnimation(parent: _controller, curve: Curves.elasticOut, reverseCurve: Curves.easeInBack).drive(Tween(begin: Offset(0, -1), end: Offset.zero));

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.dismissed) {
        widget.onDismiss?.call();
      }
    });

    _timer = Timer(widget.duration, () => _controller.reverse());

    _controller.forward();
  }

  @override
  void dispose() {
    _controller?.dispose();
    _timer?.cancel();
    super.dispose();
  }

  void _onDismiss() {
    _timer?.cancel();
    _controller?.reverse(from: 1);
  }

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: _animation,
      child: widget.builder(
        context,
        InkWell(
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
          onTap: () {
            FeedbackUtil.click();
            _onDismiss();
            widget.onTapNotification?.call(context);
          },
          child: widget.onTapChild,
        ),
      ),
    );
  }
}
