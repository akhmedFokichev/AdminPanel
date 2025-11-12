import 'package:flutter/material.dart';
import 'app_localizations.dart';

/// Расширение для удобного доступа к локализации из контекста
extension LocalizationExtension on BuildContext {
  /// Получить AppLocalizations из контекста
  AppLocalizations get l10n => AppLocalizations.of(this)!;

  /// Получить текущую локаль
  Locale get locale => Localizations.localeOf(this);

  /// Проверить, является ли текущая локаль русской
  bool get isRussian => locale.languageCode == 'ru';

  /// Проверить, является ли текущая локаль английской
  bool get isEnglish => locale.languageCode == 'en';
}

