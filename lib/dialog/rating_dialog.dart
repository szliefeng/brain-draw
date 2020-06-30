import 'package:bestBrain/dialog/show_anim_dialog.dart';
import 'package:flutter/material.dart';
import 'package:launch_review/launch_review.dart';

Future showRatingDialog(BuildContext context) async {
  // WillPopScope  ;  onWillPop: () async => false  ; 禁止返回键关闭dialog
  return await showAnimDialog(
    animType: DialogAnimType.scale,
    context: context,
    barrierColor: Color(0xe6ffffff),
    builder: (context) => WillPopScope(
      child: _RatingDialog(),
      onWillPop: () async => false,
    ),
  );
}

class _RatingDialog extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomPadding: false,
      backgroundColor: Colors.transparent,
      body: Container(
        alignment: Alignment.center,
        child: GestureDetector(
          onTap: (){
            LaunchReview.launch(androidAppId: "com.game.brain.draw", iOSAppId: "1519040487");
          },
          child: Container(
            width: 300,
            height: 300,
            color: Colors.blue,
          ),
        ),
      ),
    );
  }
}
