import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/provider/setting_dialog_model.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/music_play_util.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SettingLanguageWidget extends StatefulWidget {
  @override
  _SettingLanguageWidgetState createState() => _SettingLanguageWidgetState();
}

class _SettingLanguageWidgetState extends State<SettingLanguageWidget> {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Image.asset(R.assetsImagesSettingLanguagePic, width: 44, height: 44),
        SizedBox(width: 7),
        Expanded(
          flex: 1,
          child: Text(
            S.of(context).setting_language,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
                fontSize: 19.5,
                color: Colors.black,
                fontWeight: getFontWeight(context),
                fontFamily: getFamilyName(context)),
          ),
        ),
        GestureDetector(
          onTap: () {
            MusicPlayUtil.playButtonMusic(context);
            Provider.of<SettingDialogModel>(context, listen: false).changeShowStatus();
          },
          child: Container(
            height: 34,
            padding: EdgeInsets.symmetric(horizontal: 10),
            alignment: Alignment(-0.8, 0.0),
            decoration: BoxDecoration(
                color: Color(0xff95CE5A),
                borderRadius: BorderRadius.all(Radius.circular(16)),
                border: Border.all(color: Colors.black, width: 2.0)),
            child: Selector<SettingDialogModel, String>(
              selector: (context, model) => model.currentLanguageName,
              builder: (context, languageName, child) => Text(
                languageName,
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.black),
              ),
            ),
          ),
        )
      ],
    );
  }
}
