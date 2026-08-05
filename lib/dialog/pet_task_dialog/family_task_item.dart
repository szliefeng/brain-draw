import 'dart:async';

import 'package:bestBrain/dialog/pet_task_dialog/pet_task_button.dart';
import 'package:bestBrain/dialog/pet_task_dialog/pet_task_double_receive.dart';
import 'package:bestBrain/dialog/pet_task_dialog/pet_task_model.dart';
import 'package:bestBrain/dialog/pet_task_dialog/pet_task_progress.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/bean/pet_task_bean.dart';
import 'package:bestBrain/model/db/provider/pet_task_db_provider.dart';
import 'package:bestBrain/pages/home_page/child/home_pet_page/child/mark_tag.dart';
import 'package:bestBrain/r.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FamilyTaskItem extends StatefulWidget {
  const FamilyTaskItem({this.bean, this.db});

  final PetTaskBean? bean;

  final PetTaskDbProvider? db;

  @override
  _FamilyTaskItemState createState() => _FamilyTaskItemState();
}

class _FamilyTaskItemState extends State<FamilyTaskItem> {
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
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(color: Colors.black, fontSize: 13.sp, fontWeight: FontWeight.bold),
    );

    final coinRow = Row(
      children: [
        if(widget.bean!.rewardLight != null)
          Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(R.assetsImagesStoreLightBulb, width: 24.w, height: 24.w),
            Text(
              '+${widget.bean!.rewardLight}',
              style: TextStyle(fontWeight: FontWeight.w900, fontSize: 20.sp, color: Colors.black),
            ),
            SizedBox(width: 5.w),
          ],
        ),
        Image.asset(R.assetsImagesIcGameCoin, width: 20.w, height: 20.w),
        SizedBox(width: 3.w),
        Text(
          '+${widget.bean!.rewardCoin}',
          style: TextStyle(fontWeight: FontWeight.w900, fontSize: 20.sp, color: Colors.black),
        ),
      ],
    );

    var child;
    if (widget.db!.status == 0) {
      child = Row(
        children: [
          SizedBox(width: 14.w),
          Image.asset(widget.bean!.taskImage!, width: 42.w, height: 42.w),
          SizedBox(width: 6.w),
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              title,
              SizedBox(height: 4.w),
              coinRow,
            ],
          ),
          Spacer(),
          TaskButton(
            width: 66.w,
            height: 32.w,
            bg: Color(0xff8AD850),
            text: S.of(context).start,
            markTag: Transform.translate(
                offset: Offset(8.w, -14.w),
                child: MarkTag(child: Image.asset(R.assetsImagesIcHomeChristmasTag, width: 20.w, height: 20.w))),
            onTap: () => model.startTask(widget.db!, defaultIntervalTime: widget.bean!.time!.inMilliseconds),
          ),
          SizedBox(width: 14.w),
        ],
      );
    } else {
      child = Row(
        children: [
          SizedBox(width: 14.w),
          Image.asset(widget.bean!.taskImage!, width: 42.w, height: 42.w),
          SizedBox(width: 5.w),
          Expanded(
              child: Stack(
            children: [
              Positioned(left: 0, top: 11.w, child: SizedBox(
                  width: 134.w,
                  child: title
              )),
              Positioned(
                  left: 0,
                  top: 30.w,
                  child: ProgressTime(
                    width: 134.w,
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
                  )),
              Positioned(top: 6.w, right: 5.w, child: coinRow),
              Positioned(
                  right: 0,
                  bottom: 6.w,
                  child: TaskButton(
                    width: 66.w,
                    height: 26.w,
                    markTag: _onEnd
                        ? Transform.translate(
                            offset: Offset(8.w, -14.w),
                            child: MarkTag(
                                child: Image.asset(R.assetsImagesIcHomeChristmasTag, width: 20.w, height: 20.w)))
                        : null,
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
                  )),
            ],
          )),
          SizedBox(width: 14.w)
        ],
      );
    }
    return Container(
        width: 293.w,
        height: 68.w,
        margin: EdgeInsets.symmetric(vertical: 5.w, horizontal: 19.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.all(Radius.circular(15.w)),
          border: Border.all(color: Colors.black, width: 2.w),
        ),
        child: child);
  }
}
