import 'dart:math';

import 'package:bestBrain/model/db/provider/pet_task_db_provider.dart';
import 'package:bestBrain/widgets/stroke_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_countdown_timer/current_remaining_time.dart';
import 'package:flutter_countdown_timer/flutter_countdown_timer.dart';
import 'package:flutter_screenutil/size_extension.dart';

typedef OnEnd = void Function(bool isRefresh);

class ProgressTime extends StatefulWidget {
  const ProgressTime({this.width, this.height, this.db, this.onEnd});

  final double width;

  final double height;

  final PetTaskDbProvider db;

  final OnEnd onEnd;

  @override
  _ProgressTimeState createState() => _ProgressTimeState();
}

class _ProgressTimeState extends State<ProgressTime> {
  double _progress;

  Color _progressColor;

  int _endTime;

  double _unitProgress;

  @override
  void initState() {
    super.initState();
    // final totalTime = int.tryParse(widget.db.intervalTime);
    final totalTime = 10 * 1000;
    _endTime = int.tryParse(widget.db.time) + totalTime;
    final now = DateTime.now().millisecondsSinceEpoch;
    _unitProgress = (1.0 / totalTime) * 1000;
    final difference = _endTime - now;
    if (difference > 0) {
      _progress = 1 - (difference / totalTime);
      _progressColor = Color(0xff8AD850);
    } else {
      _progress = 1.0;
      _progressColor = Color(0xffFFD800);
    }
    debugPrint('unitProgress: $_unitProgress endTime: $_endTime  totalTime: $totalTime _progress: $_progress');
  }

  String _builderCountdownTimer(CurrentRemainingTime time) {
    String value = '';
    var hours = _getNumberAddZero(time.hours ?? 0);
    value = '$value$hours : ';
    var min = _getNumberAddZero(time.min ?? 0);
    value = '$value$min : ';
    var sec = _getNumberAddZero(time.sec ?? 0);
    value = '$value$sec';
    return value;
  }

  String _getNumberAddZero(int number) {
    assert(number != null);
    if (number < 10) {
      return "0" + number.toString();
    }
    return number.toString();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget.width,
      height: widget.height,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.all(Radius.circular(9.w)),
        border: Border.all(color: Colors.black, width: 2.w),
      ),
      child: CountdownTimer(
        endTime: _endTime > 0 ? _endTime : 0,
        widgetBuilder: (_, time) {
          debugPrint('time: ${time.toString()}');
          var text;
          if (time == null) {
            text = '00:00:00';
            _progressColor = Color(0xffFFD800);
          } else {
            text = _builderCountdownTimer(time);
          }

          _progress += _unitProgress;

          return Stack(
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: Container(
                  height: widget.height,
                  width: min(widget.width * _progress, widget.width),
                  decoration: BoxDecoration(
                    color: _progressColor,
                    borderRadius: BorderRadius.all(Radius.circular(9.w)),
                  ),
                ),
              ),
              Align(
                alignment: Alignment.center,
                child: StrokeTextWidget(text: text, fontSize: 12.sp, fontFamily: '', fontWeight: FontWeight.bold),
              )
            ],
          );
        },
        onEnd: () {
          widget.onEnd?.call(_endTime - DateTime.now().millisecondsSinceEpoch > 0);
        },
      ),
    );
  }
}