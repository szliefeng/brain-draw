import 'package:bestBrain/model/bean/language_bean.dart';
import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SettingDialogModel extends ChangeNotifier {
  bool _isShowLanguage = false;

  bool get isShowLanguage => _isShowLanguage;

  void changeShowStatus() {
    _isShowLanguage = !_isShowLanguage;
    notifyListeners();
  }

  int _currentIndex = 0;

  int get currentIndex => _currentIndex;

  final List<LanguageBean> languageList = [
    LanguageBean(languageName: "English", locale: Locale("en")),
    LanguageBean(languageName: "Deutsch", locale: Locale("de")),
    LanguageBean(languageName: "Español", locale: Locale("es")),
    LanguageBean(languageName: "Français", locale: Locale("fr")),
//    LanguageBean(languageName: "it", locale: Locale("it")),
    LanguageBean(languageName: "日本語", locale: Locale("ja")),
    LanguageBean(languageName: "대한민국", locale: Locale("ko")),
    LanguageBean(languageName: "Português", locale: Locale("pt")),
    LanguageBean(languageName: "Pусский", locale: Locale("ru")),
    LanguageBean(languageName: "中文简体", locale: Locale("zh")),
    LanguageBean(languageName: "中文繁體", locale: Locale("zh", "TW")),
  ];

  void initLocale(BuildContext context) {
    Locale locale = Provider.of<GlobalModel>(context, listen: false).currentLocale;
    debugPrint("current locale --> $locale");
    if (locale == null) {
      locale = TranslationHelper.getLocalLanguage(context);
    }
    for (int i = 0; i < languageList.length; i++) {
      if (locale == languageList[i].locale) {
        languageList[i].isSelect = true;
        _currentIndex = i;
      }
    }
    notifyListeners();
  }

  void changeLanguage(BuildContext context, int index) {
    if (_currentIndex == index) {
      return;
    } else {
      languageList[_currentIndex].isSelect = false;
      languageList[index].isSelect = true;
      _currentIndex = index;
      notifyListeners();
    }
    Provider.of<GlobalModel>(context, listen: false).logic.changeLanguage(languageList[index].locale);
  }
}
