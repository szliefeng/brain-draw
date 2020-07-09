import 'package:bestBrain/model/provider/setting_dialog_model.dart';
import 'package:bestBrain/r.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SettingLanguageWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Image.asset(R.assetsImagesSettingLanguagePic, width: 44, height: 44),
        SizedBox(width: 7),
        Text(
          "Language",
          style: TextStyle(fontSize: 19.5, color: Colors.black, fontFamily: "baloob"),
        ),
        Spacer(),
        GestureDetector(
          onTap: (){
            Provider.of<SettingDialogModel>(context,listen: false).changeShowStatus();
          },
          child: Container(
            padding: EdgeInsets.only(left: 15,right: 25,top: 5,bottom: 5),
            decoration: BoxDecoration(image: DecorationImage(image: AssetImage(R.assetsImagesSettingLanguageBgPic))),
            child: Text(
              "English",
              style: TextStyle(fontSize: 14, fontFamily: "baloob", color: Colors.black),
            ),
          ),
        )
      ],
    );
  }
}
