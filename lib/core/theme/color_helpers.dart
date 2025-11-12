import 'package:flutter/material.dart';
import 'app_colors.dart';

/// Helper функции для работы с цветами, зависящими от темы
class ColorHelpers {
  /// Получить цвет фона в зависимости от темы
  static Color backgroundColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? AppColors.backgroundDark
        : AppColors.background;
  }

  /// Получить цвет поверхности в зависимости от темы
  static Color surfaceColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? AppColors.surfaceDark
        : AppColors.surface;
  }

  /// Получить основной цвет текста в зависимости от темы
  static Color textPrimaryColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? AppColors.textPrimaryDark
        : AppColors.textPrimary;
  }

  /// Получить вторичный цвет текста в зависимости от темы
  static Color textSecondaryColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? AppColors.textSecondaryDark
        : AppColors.textSecondary;
  }

  /// Получить третичный цвет текста в зависимости от темы
  static Color textTertiaryColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? AppColors.textTertiary
        : AppColors.textTertiary;
  }

  /// Получить цвет границы в зависимости от темы
  static Color borderColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? AppColors.borderDark
        : AppColors.border;
  }

  /// Получить цвет разделителя в зависимости от темы
  static Color dividerColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? AppColors.dividerDark
        : AppColors.divider;
  }

  /// Получить цвет disabled в зависимости от темы
  static Color disabledColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? AppColors.disabledDark
        : AppColors.disabled;
  }
}

