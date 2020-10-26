import 'package:bestBrain/model/bean/people_svg_path.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/convert_tablet_size.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:native_color/native_color.dart';

import 'detective_card_photo.dart';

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
        width: convertTableWidth(context, 265),
        height: convertTableWidth(context, 348),
        margin: EdgeInsets.symmetric(horizontal: convertTableWidth(context, 51)),
        child: Container(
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
                bottom: convertTableWidth(context, 69),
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
                  right: convertTableWidth(context, 36),
                  bottom: convertTableWidth(context, 19.5),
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
      width: convertTableWidth(context, 183),
      height: convertTableWidth(context, 83),
      decoration: BoxDecoration(
        color: HexColor('#886040'),
        border: Border.all(color: HexColor('#6A4B30'), width: 3),
        borderRadius: BorderRadius.circular(15),
      ),
      alignment: Alignment.center,
      child: Text(
        taskDesc ?? '',
        style: TextStyle(color: HexColor('#DBA779'), fontSize: 16, fontWeight: FontWeight.bold),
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
      height: convertTableWidth(context, 50),
      alignment: Alignment.center,
      child: Text(
        taskTitle ?? '',
        style: TextStyle(color: HexColor('#533924'), fontSize: 26, fontWeight: FontWeight.bold),
      ),
    );
  }
}

class _Approved extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Image.asset(
      R.assetsImagesIcApproved,
      width: convertTableWidth(context, 77),
    );
  }
}
