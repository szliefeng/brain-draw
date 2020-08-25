import 'package:bestBrain/dialog/base_dialog.dart';
import 'package:bestBrain/dialog/show_scale_rebound_dialog.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/r.dart';
import 'package:flutter/material.dart';

Future showAnswerAreaTipDialog(BuildContext context) async {
  return showScaleReboundDialog(
    context: context,
    routeName: 'dialog_answer_area_tip',
    builder: (_) => _AnswerAreaTipDialog(),
  );
}

class _AnswerAreaTipDialog extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BaseDialog(
      child: Center(
        child: Container(
          width: 306,
          height: 430,
          decoration: BoxDecoration(image: DecorationImage(image: AssetImage(R.assetsImagesAnswerAreaTipDialogBg))),
          child: Stack(
            alignment: Alignment.topCenter,
            children: <Widget>[
              _Content(),
              Align(
                alignment: Alignment.topRight,
                child: _Close(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Content extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        SizedBox(height: 37),
        Image.asset(R.assetsImagesImgAreaLimit, width: 117, height: 106),
        Container(
          constraints: BoxConstraints(minHeight: 74),
          padding: EdgeInsets.symmetric(horizontal: 55),
          margin: EdgeInsets.only(top: 15),
          child: Text(
            S.of(context).area_limit,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
        ),
        Image.asset(R.assetsImagesImgAreaNotLimit, width: 117, height: 106),
        Container(
          constraints: BoxConstraints(minHeight: 74),
          padding: EdgeInsets.symmetric(horizontal: 55),
          margin: EdgeInsets.only(top: 15),
          child: Text(
            S.of(context).area_not_limit,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}

class _Close extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: ()=> Navigator.pop(context),
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Image.asset(
          R.assetsImagesIcClose,
          width: 17,
        ),
      ),
    );
  }
}
