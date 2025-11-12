import 'package:flutter/material.dart';

/// Поддерживаемые локали приложения
class AppLocale {
  static const Locale english = Locale('en', 'US');
  static const Locale russian = Locale('ru', 'RU');

  static const List<Locale> supportedLocales = [
    english,
    russian,
  ];

  /// Получить Locale по коду языка
  static Locale? fromLanguageCode(String languageCode) {
    switch (languageCode) {
      case 'en':
        return english;
      case 'ru':
        return russian;
      default:
        return english; // По умолчанию английский
    }
  }

  /// Получить название языка
  static String getLanguageName(Locale locale) {
    switch (locale.languageCode) {
      case 'en':
        return 'English';
      case 'ru':
        return 'Русский';
      default:
        return 'English';
    }
  }

  /// Получить код языка
  static String getLanguageCode(Locale locale) {
    return locale.languageCode;
  }
}

