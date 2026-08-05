import 'dart:async';

import 'package:bestBrain/dialog/pet_task_dialog/pet_task_button.dart';
import 'package:bestBrain/dialog/pet_task_dialog/pet_task_double_receive.dart';
import 'package:bestBrain/dialog/pet_task_dialog/pet_task_model.dart';
import 'package:bestBrain/dialog/pet_task_dialog/pet_task_progress.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/ad/ad_proxy.dart';
import 'package:bestBrain/model/bean/pet_task_bean.dart';
import 'package:bestBrain/model/db/provider/pet_task_db_provider.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/widgets/stroke_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SpecialTaskItem extends StatefulWidget {
  const SpecialTaskItem({this.bean, this.db});

  final PetTaskBean? bean;

  final PetTaskDbProvider? db;

  @override
  _SpecialTaskItemState createState() => _SpecialTaskItemState();
}

class _SpecialTaskItemState extends State<SpecialTaskItem> {
  bool _onEnd = false;

  @override
  void initState() {
    super.initState();
    if (widget.db!.status == 1) {
      final endTime = int.tryParse(widget.db!.time)! + int.tryParse(widget.db!.intervalTime)!;
      final now = DateTime.now().millisecondsSinceEpoch;
      final difference = endTime - now;
      if (difference <= 0) {
        _onEnd = true;
      }
    }
  }

late   Timer _timer;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    debugPrint('bean : ${widget.bean.toString()} db: ${widget.db.toString()}');
    final model = Provider.of<PetTaskModel>(context, listen: false);

    final title = Text(
      widget.bean!.taskTitle!,
      style: TextStyle(color: Colors.black, fontSize: 13.sp, fontWeight: FontWeight.bold),
    );

    final coinRow = Row(
      children: [
        Image.asset(R.assetsImagesStoreLightBulb, width: 24.w, height: 24.w),
        SizedBox(width: 3.w),
        Text(
          '+${widget.bean!.rewardLight}',
          style: TextStyle(fontWeight: FontWeight.w900, fontSize: 20.sp, color: Colors.black),
        ),
        SizedBox(width: 10.w),
        Image.asset(R.assetsImagesIcGameCoin, width: 20.w, height: 20.w),
        SizedBox(width: 3.w),
        Text(
          '+${widget.bean!.rewardCoin}',
          style: TextStyle(fontWeight: FontWeight.w900, fontSize: 20.sp, color: Colors.black),
        )
      ],
    );

    var child;
    if (widget.db!.status == 0) {
      child = Stack(
        children: [
          Container(
            height: 73.w,
            alignment: Alignment.center,
            child: Row(
              children: [
                SizedBox(width: 13.w),
                Image.asset(widget.bean!.taskImage!, width: 53.w, height: 53.w),
                SizedBox(width: 10.w),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    title,
                    SizedBox(height: 4.w),
                    coinRow,
                  ],
                ),
              ],
            ),
          ),
          Positioned(
              right: 13.w,
              bottom: 10.w,
              child: TaskButton(
                width: 66.w,
                height: 32.w,
                bg: Color(0xff8AD850),
                text: S.of(context).start,
                markTag: Transform.translate(
                    offset: Offset(8.w, -10.w),
                    child: Image.asset(R.assetsImagesPetTaskDialogWatchVideo, width: 20.w, height: 20.w)),
                onTap: () async {
                  bool isReward = await showRewarded(context, '开始宠物特别任务');
                  if (isReward) {
                    model.startTask(widget.db!, defaultIntervalTime: widget.bean!.time!.inMilliseconds);
                  }
                },
              )),
        ],
      );
    } else {
      child = Stack(
        children: [
          Container(
            height: 73.w,
            alignment: Alignment.center,
            child: Row(
              children: [
                SizedBox(width: 13.w),
                Image.asset(widget.bean!.taskImage!, width: 53.w, height: 53.w),
                SizedBox(width: 10.w),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 10.w),
                    title,
                    SizedBox(height: 4.w),
                    ProgressTime(
                      width: 175.w,
                      height: 17.w,
                      db: widget.db,
                      onEnd: () {
                        if (!_onEnd && mounted) {
                          _timer = Timer(Duration(milliseconds: 300), () {
                            setState(() {
                              _onEnd = true;
                            });
                          });
                        }
                      },
                    )
                  ],
                ),
                SizedBox(width: 14.w)
              ],
            ),
          ),
          Positioned(
            right: 13.w,
            bottom: 10.w,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                coinRow,
                SizedBox(width: 30.w),
                TaskButton(
                  width: 66.w,
                  height: 28.w,
                  text: S.of(context).receive,
                  bg: _onEnd ? Color(0xff8AD850) : Color(0xffD6D6D6),
                  onTap: () {
                    if (_onEnd) {
                      Navigator.of(context).pop();
                      showPetTaskDoubleReceiveDialog(context,
                          light: widget.bean!.rewardLight,
                          coin: widget.bean!.rewardCoin,
                          taskName: widget.bean!.taskName,
                          db: widget.db);
                    }
                  },
                )
              ],
            ),
          )
        ],
      );
    }
    return Container(
        width: 293.w,
        height: 102.w,
        margin: EdgeInsets.symmetric(vertical: 5.w, horizontal: 19.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.all(Radius.circular(15.w)),
          border: Border.all(color: Colors.black, width: 2.w),
        ),
        child: child);
  }
}
