import 'package:bestBrain/dialog/pet_task_dialog/pet_task_model.dart';
import 'package:bestBrain/dialog/show_scale_rebound_dialog.dart';
import 'package:bestBrain/model/bean/pet_task_bean.dart';
import 'package:bestBrain/model/db/provider/pet_task_db_provider.dart';
import 'package:bestBrain/pages/home_page/child/home_pet_page/child/mark_tag.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/widgets/stroke_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/size_extension.dart';
import 'package:provider/provider.dart';

Future showPetFamilyTaskDialog(BuildContext context) async {
  return await showScaleReboundDialog(
    routeName: "dialog_pet_family_task",
    context: context,
    builder: (context) => ChangeNotifierProvider(
      create: (_) => PetTaskModel(context),
      builder: (_, child) => WillPopScope(
        child: _PetFamilyTask(),
        onWillPop: () async => false,
      ),
    ),
  );
}

class _PetFamilyTask extends StatefulWidget {
  @override
  __PetFamilyTaskState createState() => __PetFamilyTaskState();
}

class __PetFamilyTaskState extends State<_PetFamilyTask> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Center(
        child: Container(
          width: 330.w,
          height: 501.w,
          decoration: BoxDecoration(
            color: Color(0xffF1F1F1),
            borderRadius: BorderRadius.all(Radius.circular(27.w)),
            border: Border.all(color: Colors.black, width: 2.w),
          ),
          child: Stack(
            children: [
              Align(
                alignment: Alignment.topCenter,
                child: Transform.translate(offset: Offset(0.0, -17.w), child: _TopTitle()),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TopTitle extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 147.w,
      height: 41.w,
      alignment: Alignment.center,
      decoration: BoxDecoration(image: DecorationImage(image: AssetImage(R.assetsImagesPetTaskTopTitleBg))),
      child: Text(
        'FAMILY TASKS',
        style: TextStyle(fontSize: 18.sp, color: Colors.black, fontWeight: FontWeight.w900),
      ),
    );
  }
}

class _FamilyTaskItem extends StatelessWidget {
  const _FamilyTaskItem({this.bean, this.db});

  final PetTaskBean bean;

  final PetTaskDbProvider db;

  @override
  Widget build(BuildContext context) {
    final title = Text(
      bean.taskTitle,
      style: TextStyle(color: Colors.black, fontSize: 13.sp, fontWeight: FontWeight.bold),
    );

    final coinRow = Row(
      children: [
        Image.asset(R.assetsImagesIcCoin, width: 20.w, height: 20.w),
        StrokeTextWidget(
          text: '+${bean.rewardCoin}',
          secondColor: Color(0xffFFCB20),
          strokeWidth: 1.w,
          fontWeight: FontWeight.w900,
          fontFamily: '',
        )
      ],
    );

    var widget;
    if (db.status == 0) {
      widget = Row(
        children: [
          SizedBox(width: 14.w),
          Image.asset(bean.taskImage, width: 42.w, height: 42.w),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              title,
              coinRow,
            ],
          ),
          Spacer(),
          _TaskButton(
            width: 66.w,
            height: 32.w,
            bg: Color(0xff8AD850),
            text: 'start',
            showMark: true,
          ),
          SizedBox(width: 14.w),
        ],
      );
    } else {
      widget = Row(
        children: [
          SizedBox(width: 14.w),
          Image.asset(bean.taskImage, width: 42.w, height: 42.w),
          SizedBox(width: 5.w),
          Expanded(
              child: Stack(
            children: [
              Positioned(left: 0, top: 11.w, child: title),
              Positioned(
                  left: 0,
                  top: 30.w,
                  child: _ProgressTime(
                    width: 134.w,
                    height: 17.w,
                  )),
              Positioned(top: 6.w, right: 0, child: coinRow),
              Positioned(
                  right: 0,
                  bottom: 8.w,
                  child: _TaskButton(width: 66, height: 26, showMark: false, text: 'Receive', bg: Color(0xffD6D6D6))),
            ],
          )),
          SizedBox(width: 14.w)
        ],
      );
    }
    return Container(
        width: 293.w,
        height: 66.w,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.all(Radius.circular(15.w)),
          border: Border.all(color: Colors.black, width: 2.w),
        ),
        child: widget);
  }
}

class _ProgressTime extends StatefulWidget {
  const _ProgressTime({this.width, this.height});

  final double width;

  final double height;

  @override
  __ProgressTimeState createState() => __ProgressTimeState();
}

class __ProgressTimeState extends State<_ProgressTime> {
  @override
  Widget build(BuildContext context) {
    return Container();
  }
}

class _TaskButton extends StatelessWidget {
  const _TaskButton({this.width, this.height, this.showMark, this.offset = Offset.zero, this.text, this.bg});

  final double width;
  final double height;
  final bool showMark;
  final Offset offset;
  final String text;
  final Color bg;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.all(Radius.circular(16.w)),
        border: Border.all(color: Colors.black, width: 2.w),
      ),
      child: Stack(
        children: [
          Align(
            alignment: Alignment.center,
            child: Text(
              text,
              style: TextStyle(color: Colors.black, fontSize: 14.sp, fontWeight: FontWeight.w400),
            ),
          ),
          Align(
            alignment: Alignment.topRight,
            child: Visibility(
                visible: showMark,
                child: MarkTag(child: Image.asset(R.assetsImagesIcHomeChristmasTag, width: 20.w, height: 20.w))),
          )
        ],
      ),
    );
  }
}
