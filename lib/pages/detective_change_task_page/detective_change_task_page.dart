import 'dart:async';

import 'package:bestBrain/model/bean/people_svg_path.dart';
import 'package:bestBrain/widgets/detective_task_card.dart';
import 'package:bestBrain/widgets/my_slide_transition.dart';
import 'package:bestBrain/widgets/tmp_admob_banner.dart';
import 'package:flutter/material.dart';
import 'package:bestBrain/utils/device_util.dart';

class DetectiveChangeTaskPage extends StatefulWidget {
  final String currentTaskTitle;
  final String currentTaskDesc;
  final PeopleSvgPath currentPeopleSvgPath;
  final String currentPhotoImage;
  final String nextTaskTitle;
  final String nextTaskDesc;
  final String nextPhotoImage;

  DetectiveChangeTaskPage({
    required this.currentTaskTitle,
    required this.currentTaskDesc,
    required this.currentPeopleSvgPath,
    required this.currentPhotoImage,
    required this.nextTaskTitle,
    required this.nextTaskDesc,
    required this.nextPhotoImage,
  });

  @override
  _DetectiveChangeTaskPageState createState() => _DetectiveChangeTaskPageState();
}

class _DetectiveChangeTaskPageState extends State<DetectiveChangeTaskPage> {
late   String taskTitle;

late   String taskDesc;

late   PeopleSvgPath? peopleSvgPath;

late   String photoImage;

late   bool isApproved;

late   Timer _timer;

  @override
  void initState() {
    super.initState();

    taskTitle = widget.currentTaskTitle;
    taskDesc = widget.currentTaskDesc;
    peopleSvgPath = widget.currentPeopleSvgPath;
    photoImage = widget.currentPhotoImage;
    isApproved = true;

    _timer = Timer(const Duration(milliseconds: 1000), () {
      setState(() {
        taskTitle = widget.nextTaskTitle;
        taskDesc = widget.nextTaskDesc;
        peopleSvgPath = null;
        photoImage = widget.nextPhotoImage;
        isApproved = false;
      });

      _timer?.cancel();
      _timer = Timer(const Duration(milliseconds: 1500), () {
        Navigator.pop(context);
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        backgroundColor: Colors.black.withOpacity(0.76),
        body: SafeArea(
          child: Column(
            children: <Widget>[
              Expanded(
                child: Center(
                  child: Hero(
                    tag: 'detective_card',
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 250),
                      transitionBuilder: (child, animation) => MySlideTransition(
                        child: child,
                        position: animation,
                        direction: AxisDirection.left,
                      ),
                      child: DetectiveTaskCard(
                        key: ValueKey('$taskTitle\_$taskDesc\_$isApproved'),
                        taskTitle: taskTitle,
                        taskDesc: taskDesc,
                        peopleSvgPath: peopleSvgPath,
                        photoImage: photoImage,
                        isApproved: isApproved,
                      ),
                    ),
                  ),
                ),
              ),
              TmpAdMobBanner(alwaysShow: true),
            ],
          ),
        ),
      ),
      onWillPop: () => Future.value(false),
    );
  }
}
