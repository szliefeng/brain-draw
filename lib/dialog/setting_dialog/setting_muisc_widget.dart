import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/model/provider/settings_tool_model.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SettingMusicWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Image.asset(R.assetsImagesSettingMusic, width: 44, height: 44),
        SizedBox(width: 7),
        Text(
          S.of(context).setting_music,
          style: TextStyle(fontSize: 19.5, color: Colors.black, fontWeight: getFontWeight(context), fontFamily: getFamilyName(context), decoration: null),
        ),
        Spacer(),
        Selector<SettingsToolModel, bool>(
          selector: (context, model) => model.music,
          builder: (context, isPlay, child) => GestureDetector(
            onTap: () => Provider.of<SettingsToolModel>(context, listen: false).logic.onMusic(),
            child: Image.asset(
              isPlay ? R.assetsImagesSettingMusiceOn : R.assetsImagesSettingMusicOff,
              width: 66,
              height: 34,
            ),
          ),
        ),
      ],
    );
  }
}
