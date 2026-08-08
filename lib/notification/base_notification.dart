import 'dart:async';

import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/utils/feedback_util.dart';
import 'package:flutter/material.dart';

typedef OnTapNotification = void Function(BuildContext context, int index);
typedef NotificationBuilder = Widget Function(BuildContext context, List<Widget> onTapWidgetList, Stream<int> timeStream);

void showNotification(
  BuildContext context, {
  required String umengKey,
  required Map<String, String> umengMap,
  required List<Widget> onTapChildList,
  required NotificationBuilder builder,
  OnTapNotification? onTapNotification,
  Duration duration = const Duration(seconds: 5),
}) {
  if (umengKey != null) umengEvent(name: 'show_$umengKey\_ntf', map: umengMap);

  OverlayEntry? _overlayEntry;

  _overlayEntry = OverlayEntry(
    builder: (_) => Align(
      alignment: Alignment.topCenter,
      child: _NotificationAnim(
        onTapChildList: onTapChildList,
        builder: builder,
        onTapNotification: (ctx, index) {
          if (umengKey != null) {
            if (onTapChildList != null && onTapChildList.length > 1) {
              // 调用方可能传入 const {} 等不可变 map，必须先复制为可修改的 map，
              // 否则 putIfAbsent 会抛 Unsupported operation: Cannot modify unmodifiable map，
              // 异常会中断 onTapNotification 调用，导致点击通知后跳转失效。
              umengMap = Map.of(umengMap ?? {});
              umengMap.putIfAbsent('type', () => '$index');
            }
            umengEvent(name: 'ntf_$umengKey', map: umengMap);
          }
          onTapNotification?.call(ctx, index);
        },
        onAutoDismiss: () {
          if (umengKey != null) {
            umengMap = Map.of(umengMap ?? {});
            umengMap.putIfAbsent('type', () => '-1');
            umengEvent(name: 'ntf_$umengKey', map: umengMap);
          }
        },
        onDismiss: () => _overlayEntry?.remove(),
        duration: duration,
      ),
    ),
  );

  Overlay.of(context).insert(_overlayEntry);
}

class _NotificationAnim extends StatefulWidget {
  final List<Widget> onTapChildList;
  final NotificationBuilder builder;
  final OnTapNotification? onTapNotification;
  final VoidCallback? onDismiss;
  final VoidCallback? onAutoDismiss;
  final Duration duration;

  _NotificationAnim({
    required this.onTapChildList,
    required this.builder,
    this.onTapNotification,
    this.onDismiss,
    this.onAutoDismiss,
    this.duration = const Duration(seconds: 5),
  });

  @override
  __NotificationAnimState createState() => __NotificationAnimState();
}

class __NotificationAnimState extends State<_NotificationAnim> with SingleTickerProviderStateMixin {
late   AnimationController _controller;
late   Animation<Offset> _animation;
  Timer? _timer;
  bool _click = false;
  int timerCount = 0;
  StreamController<int> _streamController = StreamController<int>.broadcast();

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 800), reverseDuration: const Duration(milliseconds: 250));
    _animation = CurvedAnimation(parent: _controller, curve: Curves.elasticOut, reverseCurve: Curves.easeInBack).drive(Tween(begin: Offset(0, -1), end: Offset.zero));

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.dismissed) {
        if (!_click) widget.onAutoDismiss?.call();
        widget.onDismiss?.call();
      }
    });

    if (widget.duration > Duration.zero) {
      _timer = Timer.periodic(Duration(seconds: 1), (timer) {
        timerCount++;

        _streamController.add(widget.duration.inSeconds - timerCount);
        if (timerCount >= widget.duration.inSeconds) {
          _controller.reverse();
          _timer?.cancel();
          _timer = null;
        }
      });

      WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
        _streamController.add(widget.duration.inSeconds);
      });
    }

    _controller.forward();
  }

  @override
  void dispose() {
    _controller?.dispose();
    _timer?.cancel();
    _streamController?.close();
    super.dispose();
  }

  void _onDismiss() {
    _timer?.cancel();
    _controller?.reverse(from: 1);
  }

  @override
  Widget build(BuildContext context) {
    int index = 0;

    return SlideTransition(
      position: _animation,
      child: widget.builder(
        context,
        widget.onTapChildList.map(
          (e) {
            var _index = index;
            index++;

            debugPrint('_index: $_index');

            return InkWell(
              splashColor: Colors.transparent,
              highlightColor: Colors.transparent,
              onTap: () {
                _click = true;
                FeedbackUtil.click();
                _onDismiss();
                widget.onTapNotification?.call(context, _index);
              },
              child: widget.onTapChildList[_index],
            );
          },
        ).toList(),
        _streamController.stream,
      ),
    );
  }
}
