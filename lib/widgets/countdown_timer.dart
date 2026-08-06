import 'dart:async';

import 'package:flutter/material.dart';

/// 兼容替代已停止维护的 flutter_countdown_timer 包
class CurrentRemainingTime {
  final int? hours;

  final int? min;

  final int? sec;

  const CurrentRemainingTime({this.hours, this.min, this.sec});
}

class CountdownTimer extends StatefulWidget {
  const CountdownTimer({
    Key? key,
    this.endTime,
    this.widgetBuilder,
    this.onEnd,
  }) : super(key: key);

  /// 结束时间戳（毫秒）
  final int? endTime;

  final Widget Function(BuildContext context, CurrentRemainingTime? time)? widgetBuilder;

  final VoidCallback? onEnd;

  @override
  _CountdownTimerState createState() => _CountdownTimerState();
}

class _CountdownTimerState extends State<CountdownTimer> {
late   Timer _timer;

  bool _ended = false;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (widget.endTime! <= DateTime.now().millisecondsSinceEpoch) {
        _end();
      } else {
        setState(() {});
      }
    });
  }

  void _end() {
    if (_ended) return;
    _ended = true;
    _timer?.cancel();
    setState(() {});
    widget.onEnd?.call();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  CurrentRemainingTime? _getRemainingTime() {
    final int remaining = widget.endTime! - DateTime.now().millisecondsSinceEpoch;
    if (remaining <= 0) return null;
    final int totalSeconds = remaining ~/ 1000;
    return CurrentRemainingTime(
      hours: totalSeconds ~/ 3600,
      min: (totalSeconds % 3600) ~/ 60,
      sec: totalSeconds % 60,
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_ended || widget.endTime! <= DateTime.now().millisecondsSinceEpoch) {
      return widget.widgetBuilder?.call(context, null!) ?? const SizedBox.shrink();
    }
    return widget.widgetBuilder?.call(context, _getRemainingTime()) ?? const SizedBox.shrink();
  }
}
