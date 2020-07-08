import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/bean/language_bean.dart';
import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/music_play_util.dart';
import 'package:bestBrain/widgets/click_scale_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../setting_dialog.dart';

class SettingLanguageListWidget extends StatefulWidget {
  @override
  __LanguageListWidgetState createState() => __LanguageListWidgetState();
}

class __LanguageListWidgetState extends State<SettingLanguageListWidget> {
  int _currentIndex = 0;

  final List<LanguageBean> languageList = [
    LanguageBean(languageName: "de", locale: Locale("de")),
    LanguageBean(languageName: "en", locale: Locale("en")),
    LanguageBean(languageName: "es", locale: Locale("es")),
    LanguageBean(languageName: "fr", locale: Locale("fr")),
    LanguageBean(languageName: "it", locale: Locale("it")),
    LanguageBean(languageName: "ja", locale: Locale("ja")),
    LanguageBean(languageName: "ko", locale: Locale("ko")),
    LanguageBean(languageName: "pt", locale: Locale("pt")),
    LanguageBean(languageName: "ru", locale: Locale("ru")),
    LanguageBean(languageName: "tr", locale: Locale("tr")),
    LanguageBean(languageName: "zh", locale: Locale("zh")),
    LanguageBean(languageName: "zh_cn", locale: Locale("zh_TW")),
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      debugPrint("ssss");
      setState(() {
        var locale = Provider.of<GlobalModel>(context, listen: false).currentLocale;
        languageList.firstWhere((element) => element.locale == locale).isSelect = true;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment(0.0, -0.1),
      padding: EdgeInsets.symmetric(horizontal: 14),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            constraints: BoxConstraints(maxWidth: 346, maxHeight: 428),
            child: AspectRatio(
              aspectRatio: 346 / 428,
              child: Stack(
                children: [
                  Positioned.fill(child: Image.asset(R.assetsImagesSettingLanguageBg, fit: BoxFit.contain)),
                  Align(
                    alignment: Alignment(0, -0.91),
                    child: Text(
                      S.of(context).setting_set_up,
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 24, color: Colors.black, fontFamily: "baloob"),
                    ),
                  ),
                  Align(
                      alignment: Alignment(0.0, 0.25),
                      child: Padding(
                          padding: EdgeInsets.only(left: 45, right: 45, top: 80, bottom: 40),
                          child: GridView.builder(
                            itemCount: languageList.length,
                            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                crossAxisSpacing: 14,
                                mainAxisSpacing: 10,
                                childAspectRatio: 134 / 43),
                            itemBuilder: (context, index) => AnimatedSwitcher(
                              key: ValueKey(languageList[index]),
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
                                  umengEvent(name: "select_brush", label: languageList[index].languageName);
                                  if (_currentIndex == index) {
                                    return;
                                  } else {
                                    setState(() {
                                      languageList[_currentIndex].isSelect = false;
                                      languageList[index].isSelect = true;
                                      _currentIndex = index;
                                    });
                                  }
                                  Provider.of<GlobalModel>(context, listen: false)
                                      .logic
                                      .changeLanguage(languageList[index].locale);
                                },
                                child: Container(
                                  decoration: BoxDecoration(
                                      image: DecorationImage(
                                          image: AssetImage(languageList[index].isSelect
                                              ? R.assetsImagesSettingLanguageSelectBg
                                              : R.assetsImagesSettingLanguageUnselectBg))),
                                  alignment: Alignment.center,
                                  child: Text(
                                    languageList[index].languageName,
                                    style: TextStyle(fontFamily: "baloob", fontSize: 16, color: Colors.black),
                                  ),
                                ),
                              ),
                            ),
                          )))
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
                    Provider.of<SettingDialogModel>(context, listen: false).changeShowStatus();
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
    );
  }
}
