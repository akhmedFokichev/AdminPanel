# Управление изображениями

Система централизованного управления изображениями в приложении, аналогичная системе цветов.

## Структура

- `app_images.dart` - Константы путей к изображениям
- `image_extensions.dart` - Расширения для удобного доступа к изображениям

## Структура папок для изображений

Создайте следующую структуру папок в корне проекта:

```
assets/
└── images/
    ├── icons/
    │   ├── home.png
    │   ├── settings.png
    │   ├── profile.png
    │   └── ...
    ├── illustrations/
    │   ├── empty_state.png
    │   ├── error_state.png
    │   └── ...
    ├── placeholders/
    │   ├── placeholder.png
    │   ├── avatar_placeholder.png
    │   └── ...
    ├── backgrounds/
    │   ├── pattern.png
    │   └── gradient.png
    ├── banners/
    │   ├── banner_1.png
    │   └── banner_2.png
    ├── logo.png
    ├── logo_dark.png
    ├── logo_light.png
    ├── app_icon.png
    └── app_icon_small.png
```

## Использование

### Прямой доступ к путям (рекомендуется)

```dart
import 'package:admin_panel/core/theme/app_images.dart';

Image.asset(AppImages.logo)
Image.asset(AppImages.homeIcon)
Image.asset(AppImages.appIcon)
```

### Использование helper методов

```dart
import 'package:admin_panel/core/theme/image_extensions.dart';

// Изображение с обработкой ошибок
context.getImageWidget(
  AppImages.logo,
  width: 100,
  height: 100,
)

// С placeholder
context.getImageWithPlaceholder(
  imagePath,
  placeholderPath: AppImages.placeholder,
)

// Network изображение с placeholder
context.getNetworkImageWithPlaceholder(
  'https://example.com/image.jpg',
  placeholderPath: AppImages.placeholder,
)
```

## Доступные изображения

### Логотипы
- `AppImages.logo`
- `AppImages.logoDark`
- `AppImages.logoLight`

### Иконки приложения
- `AppImages.appIcon`
- `AppImages.appIconSmall`

### Иконки навигации
- `AppImages.homeIcon`
- `AppImages.settingsIcon`
- `AppImages.profileIcon`
- `AppImages.dashboardIcon`
- `AppImages.usersIcon`
- `AppImages.productsIcon`
- `AppImages.ordersIcon`
- `AppImages.analyticsIcon`

### Иллюстрации
- `AppImages.emptyState`
- `AppImages.errorState`
- `AppImages.successState`
- `AppImages.loadingState`
- `AppImages.noData`
- `AppImages.noInternet`

### Placeholder изображения
- `AppImages.placeholder`
- `AppImages.avatarPlaceholder`
- `AppImages.productPlaceholder`

### Фоны
- `AppImages.backgroundPattern`
- `AppImages.backgroundGradient`

### Баннеры
- `AppImages.banner1`
- `AppImages.banner2`

## Примеры использования

### Простое изображение

```dart
Image.asset(
  AppImages.logo,
  width: 200,
  height: 200,
)
```

### Изображение с обработкой ошибок

```dart
context.getImageWidget(
  AppImages.logo,
  width: 200,
  height: 200,
  fit: BoxFit.cover,
  errorWidget: AppImages.placeholder,
)
```

### Изображение с placeholder

```dart
context.getImageWithPlaceholder(
  userAvatarPath,
  width: 100,
  height: 100,
  placeholderPath: AppImages.avatarPlaceholder,
)
```

### Network изображение с placeholder

```dart
context.getNetworkImageWithPlaceholder(
  'https://example.com/user-avatar.jpg',
  width: 100,
  height: 100,
  placeholderPath: AppImages.avatarPlaceholder,
)
```

### Использование в виджетах

```dart
class UserAvatar extends StatelessWidget {
  final String? imageUrl;
  
  const UserAvatar({super.key, this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(50),
      child: context.getNetworkImageWithPlaceholder(
        imageUrl,
        width: 100,
        height: 100,
        placeholderPath: context.avatarPlaceholderImage,
      ),
    );
  }
}
```

### Empty State с иллюстрацией

```dart
Column(
  mainAxisAlignment: MainAxisAlignment.center,
  children: [
    Image.asset(
      AppImages.emptyState,
      width: 200,
      height: 200,
    ),
    const SizedBox(height: 16),
    Text(
      'No data available',
      style: context.titleMedium,
    ),
  ],
)
```

## Добавление новых изображений

### Шаг 1: Добавьте файл изображения в соответствующую папку

Например: `assets/images/icons/new_icon.png`

### Шаг 2: Добавьте константу в `app_images.dart`

```dart
class AppImages {
  // ...
  static const String newIcon = 'assets/images/icons/new_icon.png';
  // ...
}
```

### Шаг 3: Используйте в коде

```dart
Image.asset(AppImages.newIcon)
```

## Настройка pubspec.yaml

Убедитесь, что в `pubspec.yaml` добавлены пути к папкам с изображениями:

```yaml
flutter:
  assets:
    - assets/images/
    - assets/images/icons/
    - assets/images/illustrations/
    - assets/images/placeholders/
    - assets/images/backgrounds/
    - assets/images/banners/
```

После добавления новых папок выполните:
```bash
flutter pub get
```

## Лучшие практики

1. **Используйте константы** - не хардкодите пути к изображениям
2. **Используйте расширения** - `context.imageName` вместо прямого доступа
3. **Всегда используйте placeholder** - для network изображений и опциональных путей
4. **Обрабатывайте ошибки** - используйте `getImageWidget` или `getImageWithPlaceholder`
5. **Оптимизируйте размеры** - используйте подходящие размеры изображений для разных экранов
6. **Группируйте по категориям** - логически разделяйте изображения по папкам

## Troubleshooting

### Изображение не отображается
- Проверьте, что путь указан правильно в `app_images.dart`
- Убедитесь, что файл существует в указанной папке
- Проверьте, что папка добавлена в `pubspec.yaml`
- Выполните `flutter clean` и `flutter pub get`

### Ошибка "Unable to load asset"
- Проверьте правильность пути в `pubspec.yaml`
- Убедитесь, что файл существует
- Проверьте регистр символов в пути (важно для Linux/Mac)
- Перезапустите приложение полностью

