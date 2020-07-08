import 'dart:collection';

import 'package:flutter/cupertino.dart';

class LanguageBean {
  final Locale locale;

  final String languageName;

  LanguageBean({this.languageName, this.locale});
}

final UnmodifiableListView<LanguageBean> languageList = UnmodifiableListView<LanguageBean>([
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
  LanguageBean(languageName: "zh_cn", locale: Locale("zh-CN")),
]);
