import 'package:bestBrain/model/db/provider/title_db_provider.dart';
import 'package:bestBrain/model/db/provider/translate_db_provider.dart';
import 'package:bestBrain/model/provider/global_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';

class TranslationHelper {
  ///翻译答案
  static Future<String> translationAnswer(BuildContext context, String answer) async {
    if (answer == null || answer.isEmpty) return answer;

    String value = answer.replaceAll(' ', '_').replaceAll('-', '_').toLowerCase();

    var provider = TranslateDbProvider();
    var result = await provider.queryTranslate(value);
    if (result == null) return answer;

    Locale locale = Provider.of<GlobalModel>(context, listen: false).currentLocale;
    String translateText = _getTranslateAnswerLocale(context, locale, result);
    debugPrint("translateText --> $translateText");

    return translateText.toString().replaceAll('_', ' ') ?? answer;
  }

  ///翻译标题
  static Future<String> translationTitle(BuildContext context, String answer) async {
    if (answer == null || answer.isEmpty) return answer;

    var provider = TitleDbProvider();
    var result = await provider.queryTranslate(answer);
    if (result == null) return answer;

    Locale locale = Provider.of<GlobalModel>(context, listen: false).currentLocale;
    String translateText = _getTranslateTitleLocale(context, locale, result);

    return translateText.toString() ?? answer;
  }

  static String _getTranslateAnswerLocale(BuildContext context, Locale locale, TranslateDbProvider provider) {
    if (locale == null) {
      locale = Localizations.localeOf(context);
    }

    if (locale.toString().contains('en')) {
      return provider.en;
    } else if (locale.toString().contains('ja')) {
      return provider.ja;
    } else if (locale.toString().contains('ru')) {
      return provider.ru;
    } else if (locale.toString().contains('ko')) {
      return provider.ko;
    } else if (locale.toString().contains('pt')) {
      return provider.pt;
    } else if (locale.toString().contains('fr')) {
      return provider.fr;
    } else if (locale.toString().contains('de')) {
      return provider.de;
    } else if (locale.toString().contains('es')) {
      return provider.es;
    } else if (isTraditional(locale.toString())) {
      return provider.zh;
    } else if (locale.toString().contains('zh')) {
      return provider.zhcn;
    } else if (locale.toString().contains('it')) {
      return provider.it;
    } else if (locale.toString().contains('tr')) {
      return provider.tr;
    } else if (locale.toString().contains("vi")) {
      return provider.vi;
    } else if (locale.toString().contains("hi")) {
      return provider.hi;
    } else {
      return provider.en;
    }
  }

  static String _getTranslateTitleLocale(BuildContext context, Locale locale, TitleDbProvider provider) {
    if (locale == null) {
      locale = Localizations.localeOf(context);
    }

    if (locale.toString().contains('en')) {
      return provider.en;
    } else if (locale.toString().contains('ja')) {
      return provider.ja;
    } else if (locale.toString().contains('ru')) {
      return provider.ru;
    } else if (locale.toString().contains('ko')) {
      return provider.ko;
    } else if (locale.toString().contains('pt')) {
      return provider.pt;
    } else if (locale.toString().contains('fr')) {
      return provider.fr;
    } else if (locale.toString().contains('de')) {
      return provider.de;
    } else if (locale.toString().contains('es')) {
      return provider.es;
    } else if (isTraditional(locale.toString())) {
      return provider.zh;
    } else if (locale.toString().contains('zh')) {
      return provider.zhcn;
    } else if (locale.toString().contains('it')) {
      return provider.it;
    } else if (locale.toString().contains('tr')) {
      return provider.tr;
    } else if (locale.toString().contains("vi")) {
      return provider.vi;
    } else if (locale.toString().contains("hi")) {
      return provider.hi;
    } else {
      return provider.en;
    }
  }

  static Locale getLocalLanguage(BuildContext context) {
    Locale locale = Localizations.localeOf(context);

    debugPrint("locale --> ${locale.toString()}");

    if (locale.toString().contains('en')) {
      return Locale("en");
    } else if (locale.toString().contains('ja')) {
      return Locale("ja");
    } else if (locale.toString().contains('ru')) {
      return Locale("ru");
    } else if (locale.toString().contains('ko')) {
      return Locale("ko");
    } else if (locale.toString().contains('pt')) {
      return Locale("pt");
    } else if (locale.toString().contains('fr')) {
      return Locale("fr");
    } else if (locale.toString().contains('de')) {
      return Locale("de");
    } else if (locale.toString().contains('es')) {
      return Locale("es");
    } else if (isTraditional(locale.toString())) {
      return Locale("zh", "TW");
    } else if (locale.toString().contains('zh')) {
      return Locale("zh");
    } else if (locale.toString().contains('it')) {
      return Locale("it");
    } else if (locale.toString().contains('tr')) {
      return Locale("tr");
    } else if (locale.toString().contains("vi")) {
      return Locale("vi");
    } else if (locale.toString().contains("hi")) {
      return Locale("hi");
    } else {
      return Locale("en");
    }
  }
}

String getFamilyName(BuildContext context) {
  Locale locale = getLocale(context);
  var language = locale.toString();

  if (language.contains("ja") || isTraditional(language)) {
    return "yuanTW";
  } else if (language.contains("zh")) {
    return "yuan";
  } else if (language.contains("ru") || language.contains("ko") || language.contains("hi")) {
    return "";
  } else {
    return "baloob";
  }
}

FontWeight getFontWeight(BuildContext context) {
  Locale locale = getLocale(context);
  var language = locale.toString();
  if (language.contains("ru") || language.contains("ko") || language.contains("hi")) {
    return FontWeight.bold;
  }
  return null;
}

String getTitleFamilyName(BuildContext context) {
  Locale locale = getLocale(context);
  var language = locale.toString();

  if (language.contains("ja") || isTraditional(language)) {
    return "yuanTW";
  } else if (language.contains("ru") || language.contains("ko") || language.contains("vi")|| language.contains("hi")) {
    return "";
  } else {
    return "yuan";
  }
}

Locale getLocale(BuildContext context) {
  Locale locale = Provider.of<GlobalModel>(context, listen: false).currentLocale;
  if (locale == null) {
    locale = Localizations.localeOf(context);
  }
  return locale;
}

FontWeight getTitleFontWeight(BuildContext context) {
  Locale locale = getLocale(context);
  var language = locale.toString();
  if (language.contains("ru") || language.contains("ko") || language.contains("vi")|| language.contains("hi")) {
    return FontWeight.bold;
  }
  return null;
}

double getTextLength(BuildContext context) {
  Locale locale = getLocale(context);
  var language = locale.toString();
  if (language.contains("zh") || isTraditional(language) || language.contains("ko")) {
    return 22.0;
  } else if (language.contains("ja")) {
    return 20.0;
  } else if (language.contains("vi") || language.contains("pt")|| language.contains("hi")) {
    return 12.0;
  } else if (language.contains("fr")) {
    return 10.0;
  } else {
    return 13.0;
  }
}

///是否是繁体字
bool isTraditional(String language) {
  return language.contains("TW") || language.contains('HK') || language.contains('MO');
}
