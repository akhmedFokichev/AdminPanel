import 'package:flutter/material.dart';

/// Константы для названий кастомных шрифтов
class AppFonts {
  // Основной шрифт (для body текста)
  static const String primary =
      'Inter'; // или 'Roboto', 'SF Pro Display' и т.д.

  // Вторичный шрифт (для заголовков)
  static const String secondary = 'Inter'; // или 'Poppins', 'Montserrat' и т.д.

  // Моноширинный шрифт (для кода, чисел)
  static const String monospace =
      'RobotoMono'; // или 'Fira Code', 'JetBrains Mono'

  // Декоративный шрифт (опционально)
  static const String decorative = 'Inter'; // или любой декоративный шрифт

  // Private constructor to prevent instantiation
  AppFonts._();
}

/// Вспомогательный класс для получения TextStyle с кастомным шрифтом
class AppFontStyles {
  /// Получить TextStyle с указанным шрифтом и параметрами
  static TextStyle withFont({
    required String fontFamily,
    double? fontSize,
    FontWeight? fontWeight,
    double? letterSpacing,
    double? height,
    Color? color,
  }) {
    return TextStyle(
      fontFamily: fontFamily,
      fontSize: fontSize,
      fontWeight: fontWeight,
      letterSpacing: letterSpacing,
      height: height,
      color: color,
    );
  }

  // Private constructor to prevent instantiation
  AppFontStyles._();
}
