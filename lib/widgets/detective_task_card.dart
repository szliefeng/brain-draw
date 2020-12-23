import 'package:bestBrain/model/bean/people_svg_path.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/tablet_size_extension.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:native_color/native_color.dart';

import 'detective_card_photo.dart';
import 'package:flutter_screenutil/size_extension.dart';

class DetectiveTaskCard extends StatelessWidget {
  final String taskTitle;
  final String taskDesc;
  final PeopleSvgPath peopleSvgPath;
  final String photoImage;
  final bool isApproved;

  DetectiveTaskCard({
    Key key,
    @required this.taskTitle,
    @required this.taskDesc,
    this.peopleSvgPath,
    this.photoImage,
    this.isApproved = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Material(
      type: MaterialType.transparency,
      child: Container(
        width: double.infinity,
        alignment: Alignment.center,
        child: Container(
          width: 265.tws_1_5,
          height: 348.tws_1_5,
          decoration: BoxDecoration(
            image: DecorationImage(image: AssetImage(R.assetsImagesTaskCard)),
          ),
          child: Stack(
            alignment: Alignment.center,
            children: <Widget>[
              // Photo
              DetectiveCardPhoto(
                peopleSvgPath: peopleSvgPath,
                image: photoImage,
              ),
              // Title
              Positioned(
                bottom: 69.tws_1_5,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    _Task(taskTitle: taskTitle),
                    _Desc(taskDesc: taskDesc),
                  ],
                ),
              ),
              // APPROVED
              if (isApproved)
                Positioned(
                  right: 36.tws_1_5,
                  bottom: 19.5.tws_1_5,
                  child: _Approved(),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Desc extends StatelessWidget {
  final String taskDesc;

  _Desc({this.taskDesc});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 183.tws_1_5,
      height: 83.tws_1_5,
      decoration: BoxDecoration(
        color: HexColor('#886040'),
        border: Border.all(color: HexColor('#6A4B30'), width: 3.w),
        borderRadius: BorderRadius.circular(15.w),
      ),
      alignment: Alignment.center,
      child: Text(
        taskDesc ?? '',
        style: TextStyle(color: HexColor('#DBA779'), fontSize: 16.sp, fontWeight: FontWeight.bold),
        textAlign: TextAlign.center,
      ),
    );
  }
}

class _Task extends StatelessWidget {
  final String taskTitle;

  _Task({this.taskTitle});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50.tws_1_5,
      alignment: Alignment.center,
      child: Text(
        taskTitle ?? '',
        style: TextStyle(color: HexColor('#533924'), fontSize: 26.sp, fontWeight: FontWeight.bold),
      ),
    );
  }
}

class _Approved extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Image.asset(
      R.assetsImagesIcApproved,
      width: 77.tws_1_5,
    );
  }
}
