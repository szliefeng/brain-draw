import 'package:flutter/cupertino.dart';

class TranslationHelper {
//  Future<String> translation(BuildContext context, String text) async {
//    if (text == null || text.isEmpty) return text;
//
//    String value = text.replaceAll(' ', '_').replaceAll('-', '_').toLowerCase();
//    var result = await sql.query(conditions: {'EN': value});
//
//    if (result == null || result.length == 0) return text;
//
////    Translation translation = Translation.fromJson(result[0]);
//
//    String localLanguage = getLocalLanguage(context);
//    return result[0][localLanguage].toString().replaceAll('_', ' ') ?? text;
//  }

  static String getLocalLanguageName(BuildContext context) {
    Locale locale = Localizations.localeOf(context);

    if (locale.toString().contains('en')) {
      return 'EN';
    } else if (locale.toString().contains('ja')) {
      return 'JA';
    } else if (locale.toString().contains('ru')) {
      return 'RU';
    } else if (locale.toString().contains('ko')) {
      return 'KO';
    } else if (locale.toString().contains('pt')) {
      return 'PT';
    } else if (locale.toString().contains('fr')) {
      return 'FR';
    } else if (locale.toString().contains('de')) {
      return 'DE';
    } else if (locale.toString().contains('es')) {
      return 'ES';
    } else if (locale.toString().contains('zh_CN')) {
      return 'ZH__CN';
    } else if (locale.toString().contains('zh')) {
      return 'ZH';
    } else if (locale.toString().contains('it')) {
      return 'IT';
    } else if (locale.toString().contains('tr')) {
      return 'TR';
    } else {
      return 'EN';
    }
  }

  static Locale getLocalLanguage(BuildContext context) {
    Locale locale = Localizations.localeOf(context);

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
    } else if (locale.toString().contains('zh_CN')) {
      return Locale("zh_TW");
    } else if (locale.toString().contains('zh')) {
      return Locale("zh");
    } else if (locale.toString().contains('it')) {
      return Locale("it");
    } else if (locale.toString().contains('tr')) {
      return Locale("tr");
    } else {
      return Locale("en");
    }
  }
}
