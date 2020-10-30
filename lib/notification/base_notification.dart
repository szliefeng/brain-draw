import 'dart:async';

import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:flutter/material.dart';

typedef ShowNotificationCallback = Function(VoidCallback onDismiss);
typedef OnTapNotification = void Function(BuildContext context);

void showNotification(
  BuildContext context, {
  @required String umengKey,
  @required Map<String, String> umengMap,
  @required Widget child,
  @required ShowNotificationCallback callback,
  Duration duration = const Duration(seconds: 5),
}) {
  if (umengKey != null) umengEvent(name: 'show_$umengKey\_notification', map: umengMap);

  OverlayEntry _overlayEntry;

  _overlayEntry = OverlayEntry(
    builder: (_) => Align(
      alignment: Alignment.topCenter,
      child: Builder(builder: (_) {
        var _onDismiss;

        var onDismiss = () {
          if (umengKey != null) umengEvent(name: 'notification_$umengKey\_click', map: umengMap);

          _onDismiss?.call();
        };

        callback?.call(onDismiss);

        return NotificationAnim(
          child: child,
          callback: (onDismiss) => _onDismiss = onDismiss,
          onDismiss: () => _overlayEntry?.remove(),
          duration: duration,
        );
      }),
    ),
  );

  Overlay.of(context).insert(_overlayEntry);
}

class NotificationAnim extends StatefulWidget {
  final Widget child;
  final ShowNotificationCallback callback;
  final VoidCallback onDismiss;
  final Duration duration;

  NotificationAnim({
    @required this.child,
    @required this.callback,
    @required this.onDismiss,
    this.duration = const Duration(seconds: 5),
  });

  @override
  _NotificationAnimState createState() => _NotificationAnimState();
}

class _NotificationAnimState extends State<NotificationAnim> with SingleTickerProviderStateMixin {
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

    widget.callback?.call(onDismiss);
  }

  @override
  void dispose() {
    _controller?.dispose();
    _timer?.cancel();
    super.dispose();
  }

  void onDismiss() {
    _timer?.cancel();
    _controller?.reverse(from: 1);
  }

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: _animation,
      child: widget.child,
    );
  }
}
