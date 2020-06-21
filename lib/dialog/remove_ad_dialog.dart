import 'package:bestBrain/dialog/show_anim_dialog.dart';
import 'package:bestBrain/generated/i18n.dart';
import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/widgets/click_scale_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

Future showRemoveAdDialog(BuildContext context) async {
  // WillPopScope  ;  onWillPop: () async => false  ; 禁止返回键关闭dialog
  return showAnimDialog(
    animType: DialogAnimType.scale,
    context: context,
    builder: (context) => WillPopScope(
      child: _RemoveAdDialog(),
      onWillPop: () async => false,
    ),
  );
}

class _RemoveAdDialog extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.transparent,
        body: Container(
            alignment: Alignment(0.0, -0.1),
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 14),
              constraints: BoxConstraints(maxHeight: 420),
              child: Stack(
                children: [
                  Positioned.fill(
                      child: Image.asset(
                    R.assetsImagesRemoveAdBg,
                    fit: BoxFit.contain,
                  )),
                  Align(
                    alignment: Alignment(0.82, -0.92),
                    child: GestureDetector(
                        onTap: () {
                          Navigator.of(context).pop();
                        },
                        child: Image.asset(R.assetsImagesRemoveAdClose, width: 27, height: 27)),
                  ),
                  Positioned(
                    left: 0,
                    right: 0,
                    top: 33,
                    bottom: 33,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "REMOVE ADS",
                          style: TextStyle(fontSize: 24, color: Colors.black, fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 12),
                        Expanded(
                          flex: 1,
                          child: Image.asset(R.assetsImagesRemoveAdTrash),
                        ),
                        SizedBox(
                          height: 23,
                        ),
                        Container(
                          width: 200,
                          height: 77,
                          alignment: Alignment.center,
                          decoration:
                              BoxDecoration(image: DecorationImage(image: AssetImage(R.assetsImagesRemoveAdPriceBg))),
                          child: Text(
                            "9.99",
                            style: TextStyle(fontSize: 20, color: Colors.white),
                          ),
                        )
                      ],
                    ),
                  )
                ],
              ),
            )));
  }
}
