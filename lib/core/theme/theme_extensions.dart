import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_text_styles.dart';

/// Расширения для удобного доступа к цветам из контекста
extension AppColorsExtension on BuildContext {
  // Primary colors
  Color get primaryColor => AppColors.primary;
  Color get primaryDarkColor => AppColors.primaryDark;
  Color get primaryLightColor => AppColors.primaryLight;

  // Secondary colors
  Color get secondaryColor => AppColors.secondary;
  Color get secondaryDarkColor => AppColors.secondaryDark;
  Color get secondaryLightColor => AppColors.secondaryLight;

  // Accent colors
  Color get accentColor => AppColors.accent;
  Color get accentDarkColor => AppColors.accentDark;
  Color get accentLightColor => AppColors.accentLight;

  // Background colors
  Color get backgroundColor => Theme.of(this).brightness == Brightness.dark
      ? AppColors.backgroundDark
      : AppColors.background;
  Color get surfaceColor => Theme.of(this).brightness == Brightness.dark
      ? AppColors.surfaceDark
      : AppColors.surface;

  // Text colors
  Color get textPrimaryColor => Theme.of(this).brightness == Brightness.dark
      ? AppColors.textPrimaryDark
      : AppColors.textPrimary;
  Color get textSecondaryColor => Theme.of(this).brightness == Brightness.dark
      ? AppColors.textSecondaryDark
      : AppColors.textSecondary;
  Color get textTertiaryColor => Theme.of(this).brightness == Brightness.dark
      ? AppColors.textTertiary
      : AppColors.textTertiary;

  // Status colors
  Color get successColor => AppColors.success;
  Color get errorColor => AppColors.error;
  Color get warningColor => AppColors.warning;
  Color get infoColor => AppColors.info;

  // Border colors
  Color get borderColor => Theme.of(this).brightness == Brightness.dark
      ? AppColors.borderDark
      : AppColors.border;

  // Divider colors
  Color get dividerColor => Theme.of(this).brightness == Brightness.dark
      ? AppColors.dividerDark
      : AppColors.divider;

  // Disabled colors
  Color get disabledColor => Theme.of(this).brightness == Brightness.dark
      ? AppColors.disabledDark
      : AppColors.disabled;
}

/// Расширения для удобного доступа к текстовым стилям из контекста
extension AppTextStylesExtension on BuildContext {
  TextStyle get displayLarge => AppTextStyles.displayLarge;
  TextStyle get displayMedium => AppTextStyles.displayMedium;
  TextStyle get displaySmall => AppTextStyles.displaySmall;

  TextStyle get headlineLarge => AppTextStyles.headlineLarge;
  TextStyle get headlineMedium => AppTextStyles.headlineMedium;
  TextStyle get headlineSmall => AppTextStyles.headlineSmall;

  TextStyle get titleLarge => AppTextStyles.titleLarge;
  TextStyle get titleMedium => AppTextStyles.titleMedium;
  TextStyle get titleSmall => AppTextStyles.titleSmall;

  TextStyle get bodyLarge => AppTextStyles.bodyLarge;
  TextStyle get bodyMedium => AppTextStyles.bodyMedium;
  TextStyle get bodySmall => AppTextStyles.bodySmall;

  TextStyle get labelLarge => AppTextStyles.labelLarge;
  TextStyle get labelMedium => AppTextStyles.labelMedium;
  TextStyle get labelSmall => AppTextStyles.labelSmall;

  TextStyle get buttonStyle => AppTextStyles.button;
  TextStyle get captionStyle => AppTextStyles.caption;
  TextStyle get overlineStyle => AppTextStyles.overline;
  TextStyle get monospaceStyle => AppTextStyles.monospace;
}

/// Расширение для проверки темы
extension ThemeExtension on BuildContext {
  bool get isDarkMode => Theme.of(this).brightness == Brightness.dark;
  bool get isLightMode => Theme.of(this).brightness == Brightness.light;
}
