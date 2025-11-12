import 'package:flutter/material.dart';
import 'app_images.dart';

/// Вспомогательные методы для работы с изображениями
extension ImageHelperExtension on BuildContext {
  /// Получить Image widget с обработкой ошибок
  Widget getImageWidget(
    String imagePath, {
    double? width,
    double? height,
    BoxFit fit = BoxFit.cover,
    String? placeholder,
    String? errorWidget,
  }) {
    return Image.asset(
      imagePath,
      width: width,
      height: height,
      fit: fit,
      errorBuilder: (context, error, stackTrace) {
        return Image.asset(
          errorWidget ?? AppImages.placeholder,
          width: width,
          height: height,
          fit: fit,
        );
      },
    );
  }

  /// Получить Image widget с placeholder
  Widget getImageWithPlaceholder(
    String? imagePath, {
    double? width,
    double? height,
    BoxFit fit = BoxFit.cover,
    String placeholderPath = AppImages.placeholder,
  }) {
    if (imagePath == null || imagePath.isEmpty) {
      return Image.asset(
        placeholderPath,
        width: width,
        height: height,
        fit: fit,
      );
    }

    return Image.asset(
      imagePath,
      width: width,
      height: height,
      fit: fit,
      errorBuilder: (context, error, stackTrace) {
        return Image.asset(
          placeholderPath,
          width: width,
          height: height,
          fit: fit,
        );
      },
    );
  }

  /// Получить Network Image с placeholder
  Widget getNetworkImageWithPlaceholder(
    String? imageUrl, {
    double? width,
    double? height,
    BoxFit fit = BoxFit.cover,
    String placeholderPath = AppImages.placeholder,
  }) {
    if (imageUrl == null || imageUrl.isEmpty) {
      return Image.asset(
        placeholderPath,
        width: width,
        height: height,
        fit: fit,
      );
    }

    return Image.network(
      imageUrl,
      width: width,
      height: height,
      fit: fit,
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return Image.asset(
          placeholderPath,
          width: width,
          height: height,
          fit: fit,
        );
      },
      errorBuilder: (context, error, stackTrace) {
        return Image.asset(
          placeholderPath,
          width: width,
          height: height,
          fit: fit,
        );
      },
    );
  }
}

