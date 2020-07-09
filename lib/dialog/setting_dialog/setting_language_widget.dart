import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/provider/setting_dialog_model.dart';
import 'package:bestBrain/r.dart';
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
        Text(
          S.of(context).setting_language,
          style: TextStyle(fontSize: 19.5, color: Colors.black, fontFamily: getFamilyName(context)),
        ),
        Spacer(),
        GestureDetector(
          onTap: () {
            Provider.of<SettingDialogModel>(context, listen: false).changeShowStatus();
          },
          child: Container(
            padding: EdgeInsets.only(left: 15, right: 25, top: 5, bottom: 5),
            decoration: BoxDecoration(image: DecorationImage(image: AssetImage(R.assetsImagesSettingLanguageBgPic))),
            child: Selector<SettingDialogModel, String>(
              selector: (context, model) => model.currentLanguageName,
              builder: (context, languageName, child) => Text(
                languageName,
                style: TextStyle(fontSize: 14, fontFamily: getFamilyName(context), color: Colors.black),
              ),
            ),
          ),
        )
      ],
    );
  }
}
