import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/provider/setting_dialog_model.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/music_play_util.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:bestBrain/widgets/click_scale_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SettingLanguageListWidget extends StatefulWidget {
  @override
  __LanguageListWidgetState createState() => __LanguageListWidgetState();
}

class __LanguageListWidgetState extends State<SettingLanguageListWidget> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<SettingDialogModel>(
      builder: (context, model, child) => Container(
        alignment: Alignment(0.0, -0.1),
        padding: EdgeInsets.symmetric(horizontal: 14),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              constraints: BoxConstraints(maxWidth: 328 * 1.1, maxHeight: 467 * 1.1),
              child: AspectRatio(
                aspectRatio: 328 / 467,
                child: Stack(
                  children: [
                    Positioned.fill(child: Image.asset(R.assetsImagesSettingLanguageBg, fit: BoxFit.contain)),
                    Align(
                      alignment: Alignment(0, -0.88),
                      child: Container(
                        height: 45,
                        alignment: Alignment.center,
                        child: Text(
                          S.of(context).setting_set_up,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              fontSize: 24,
                              color: Colors.black,
                              fontFamily: getFamilyName(context),
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                    Align(
                      alignment: Alignment(0.0, 0.2),
                      child: GridView.builder(
                        shrinkWrap: true,
                        padding: EdgeInsets.only(left: 35, right: 35),
                        itemCount: model.languageList.length,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2, crossAxisSpacing: 14, mainAxisSpacing: 10, childAspectRatio: 134 / 43),
                        itemBuilder: (context, index) => AnimatedSwitcher(
                          key: ValueKey(model.languageList[index]),
                          duration: Duration(milliseconds: 200),
                          transitionBuilder: (child, animation) {
                            return FadeTransition(
                              opacity: animation,
                              child: child,
                            );
                          },
                          child: GestureDetector(
                            onTap: () {
                              MusicPlayUtil.playButtonMusic(context);
                              umengEvent(name: "select_brush", label: model.languageList[index].languageName);
                              model.changeLanguage(context, index);
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                  image: DecorationImage(
                                      image: AssetImage(model.languageList[index].isSelect
                                          ? R.assetsImagesSettingLanguageSelectBg
                                          : R.assetsImagesSettingLanguageUnselectBg))),
                              alignment: Alignment.center,
                              child: Text(
                                model.languageList[index].languageName,
                                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.black),
                              ),
                            ),
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
            SizedBox(height: 18),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: <Widget>[
                ClickScaleWidget(
                    onTap: () {
                      umengEvent(name: "setting_language_back");
                      MusicPlayUtil.playButtonMusic(context);
                      model.changeShowStatus();
                    },
                    width: 44,
                    height: 44,
                    scale: 0.9,
                    child: Image.asset(R.assetsImagesSettingLanguageBack, width: 44, height: 44)),
                ClickScaleWidget(
                    onTap: () {
                      umengEvent(name: "setting_language_close");
                      MusicPlayUtil.playButtonMusic(context);
                      Navigator.of(context).pop();
                    },
                    width: 44,
                    height: 44,
                    scale: 0.9,
                    child: Image.asset(R.assetsImagesSettingLanguageClose, width: 44, height: 44))
              ],
            ),
          ],
        ),
      ),
    );
  }
}
