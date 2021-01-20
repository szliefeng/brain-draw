import 'package:flutter/material.dart';
import 'package:flutter_screenutil/size_extension.dart';

class TaskButton extends StatelessWidget {
  const TaskButton({this.width, this.height, this.markTag, this.offset = Offset.zero, this.text, this.bg, this.onTap});

  final double width;
  final double height;
  final Widget markTag;
  final Offset offset;
  final String text;
  final Color bg;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        onTap?.call();
      },
      child: Container(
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
                style: TextStyle(color: Colors.black, fontSize: 14.sp, fontWeight: FontWeight.w900),
              ),
            ),
            if (markTag != null)
            Align(
              alignment: Alignment.topRight,
              child: Transform.translate(
                offset: Offset(8.w, -14.w),
                child: markTag),
              ),
          ],
        ),
      ),
    );
  }
}