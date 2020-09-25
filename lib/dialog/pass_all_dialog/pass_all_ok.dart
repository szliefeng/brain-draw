import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/widgets/stroke_text_widget.dart';
import 'package:flutter/material.dart';

class PassAllOk extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: ()=> Navigator.pop(context),
      child: Container(
        width: 200,
        height: 77,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(R.assetsImagesPassAllOk),
          ),
        ),
        child: StrokeTextWidget(
          text: S.of(context).OK,
          fontSize: 28,
        ),
      ),
    );
  }
}
