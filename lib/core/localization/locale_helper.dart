import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'app_locale.dart';

/// Helper класс для управления локалью приложения
class LocaleHelper {
  static const String _localeKey = 'app_locale';

  /// Получить сохраненную локаль из SharedPreferences
  static Future<Locale?> getSavedLocale() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final localeCode = prefs.getString(_localeKey);
      
      if (localeCode != null) {
        return AppLocale.fromLanguageCode(localeCode);
      }
    } catch (e) {
      // Если ошибка, возвращаем null
    }
    return null;
  }

  /// Сохранить локаль в SharedPreferences
  static Future<void> saveLocale(Locale locale) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_localeKey, locale.languageCode);
    } catch (e) {
      // Игнорируем ошибки сохранения
    }
  }

  /// Получить системную локаль устройства
  static Locale getSystemLocale() {
    final systemLocale = WidgetsBinding.instance.platformDispatcher.locale;
    
    // Проверяем, поддерживается ли системная локаль
    if (AppLocale.supportedLocales.any(
      (locale) => locale.languageCode == systemLocale.languageCode,
    )) {
      return systemLocale;
    }
    
    // Если не поддерживается, возвращаем английский по умолчанию
    return AppLocale.english;
  }

  /// Получить локаль приложения (сначала сохраненная, потом системная)
  static Future<Locale> getAppLocale() async {
    final savedLocale = await getSavedLocale();
    if (savedLocale != null) {
      return savedLocale;
    }
    return getSystemLocale();
  }

  /// Переключить локаль
  static Future<Locale> toggleLocale(Locale currentLocale) async {
    final newLocale = currentLocale.languageCode == 'en'
        ? AppLocale.russian
        : AppLocale.english;
    
    await saveLocale(newLocale);
    return newLocale;
  }

  /// Установить локаль
  static Future<void> setLocale(Locale locale) async {
    if (AppLocale.supportedLocales.contains(locale)) {
      await saveLocale(locale);
    }
  }
}

