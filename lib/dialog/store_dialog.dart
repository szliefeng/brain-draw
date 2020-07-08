import 'dart:ui';

import 'package:bestBrain/dialog/show_scale_rebound_dialog.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/pages/store_page.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/music_play_util.dart';
import 'package:bestBrain/widgets/click_scale_widget.dart';
import 'package:flutter/material.dart';

Future showStoreDialog(BuildContext context) async {
  // WillPopScope  ;  onWillPop: () async => false  ; 禁止返回键关闭dialog
  return await showScaleReboundDialog(
    routeName: "dialog_store",
    context: context,
    builder: (context) => WillPopScope(
      child: _StoreDialog(),
      onWillPop: () async => false,
    ),
  );
}

class _StoreDialog extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.transparent,
        body: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 7, sigmaY: 7),
          child: Container(
            alignment: Alignment(0.0, 0.1),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Container(
                    constraints: BoxConstraints(
                      maxWidth: 337,
                      maxHeight: 438,
                    ),
                    decoration: BoxDecoration(image: DecorationImage(image: AssetImage(R.assetsImagesStoreDialogBg))),
                    child: AspectRatio(
                        aspectRatio: 337 / 438,
                        child: Padding(
                            padding: EdgeInsets.only(top: 50),
                            child: StoreWidget(
                              padding: EdgeInsets.only(left: 36, right: 36),
                            )))),
                SizedBox(height: 18),
                ClickScaleWidget(
                    onTap: () {
                      umengEvent(name: "store_dialog_close");
                      MusicPlayUtil.playButtonMusic(context);
                      Navigator.of(context).pop();
                    },
                    width: 44,
                    height: 44,
                    scale: 0.9,
                    child: Image.asset(R.assetsImagesSettingClose, width: 44, height: 44))
              ],
            ),
          ),
        ));
  }
}
