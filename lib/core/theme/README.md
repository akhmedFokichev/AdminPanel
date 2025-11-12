# Дизайн-система

Эта папка содержит все компоненты дизайн-системы приложения: цвета, текстовые стили и темы.

## Структура

- `app_colors.dart` - Все цвета приложения
- `app_fonts.dart` - Константы названий кастомных шрифтов
- `app_text_styles.dart` - Текстовые стили (Material Design 3) с кастомными шрифтами
- `app_theme.dart` - Светлая и темная темы
- `theme_extensions.dart` - Расширения для удобного доступа к цветам и стилям
- `FONTS_SETUP.md` - Инструкция по настройке кастомных шрифтов

## Использование

### Цвета

#### Прямой доступ:
```dart
import 'package:admin_panel/core/theme/app_colors.dart';

Container(
  color: AppColors.primary,
  child: Text('Text', style: TextStyle(color: AppColors.textPrimary)),
)
```

#### Через расширения контекста (рекомендуется):
```dart
import 'package:admin_panel/core/theme/theme_extensions.dart';

Container(
  color: context.primaryColor,
  child: Text('Text', style: TextStyle(color: context.textPrimaryColor)),
)
```

### Текстовые стили

#### Прямой доступ:
```dart
import 'package:admin_panel/core/theme/app_text_styles.dart';

Text('Title', style: AppTextStyles.headlineMedium)
```

#### Через расширения контекста (рекомендуется):
```dart
import 'package:admin_panel/core/theme/theme_extensions.dart';

Text('Title', style: context.headlineMedium)
```

### Темы

Темы уже подключены в `main.dart`. Приложение автоматически переключается между светлой и темной темой в зависимости от системных настроек.

Для ручного переключения темы можно использовать:
```dart
ThemeMode.light  // Светлая тема
ThemeMode.dark   // Темная тема
ThemeMode.system // Системная тема (по умолчанию)
```

## Доступные цвета

### Primary (Основные)
- `primary` - Основной цвет
- `primaryDark` - Темный вариант
- `primaryLight` - Светлый вариант

### Secondary (Вторичные)
- `secondary` - Вторичный цвет
- `secondaryDark` - Темный вариант
- `secondaryLight` - Светлый вариант

### Accent (Акцентные)
- `accent` - Акцентный цвет
- `accentDark` - Темный вариант
- `accentLight` - Светлый вариант

### Status (Статусы)
- `success` - Успех (зеленый)
- `error` - Ошибка (красный)
- `warning` - Предупреждение (желтый)
- `info` - Информация (синий)

### Text (Текст)
- `textPrimary` - Основной текст
- `textSecondary` - Вторичный текст
- `textTertiary` - Третичный текст

### Background (Фон)
- `background` - Фон приложения
- `surface` - Фон карточек и поверхностей

## Доступные текстовые стили

### Display
- `displayLarge`, `displayMedium`, `displaySmall`

### Headline
- `headlineLarge`, `headlineMedium`, `headlineSmall`

### Title
- `titleLarge`, `titleMedium`, `titleSmall`

### Body
- `bodyLarge`, `bodyMedium`, `bodySmall`

### Label
- `labelLarge`, `labelMedium`, `labelSmall`

### Дополнительные
- `button` - Стиль для кнопок
- `caption` - Подпись
- `overline` - Надчеркивание
- `monospace` - Моноширинный стиль для кода и чисел

## Кастомные шрифты

Все текстовые стили используют кастомные шрифты, определенные в `app_fonts.dart`:
- **Primary** - основной шрифт для body текста
- **Secondary** - шрифт для заголовков (Display, Headline, Title)
- **Monospace** - моноширинный шрифт для кода

### Настройка шрифтов

Подробная инструкция по добавлению кастомных шрифтов находится в файле `FONTS_SETUP.md`.

**Быстрый старт:**
1. Добавьте файлы шрифтов в папку `fonts/` в корне проекта
2. Обновите `pubspec.yaml` (см. `FONTS_SETUP.md`)
3. Измените названия шрифтов в `app_fonts.dart` под ваши файлы
4. Запустите `flutter pub get` и перезапустите приложение

### Использование моноширинного шрифта

```dart
// Для кода
Text('const code = 123;', style: AppTextStyles.monospace)

// Или через расширения
Text('const code = 123;', style: context.monospaceStyle)
```

## Примеры использования

### Карточка с цветами
```dart
Card(
  child: Padding(
    padding: EdgeInsets.all(16),
    child: Column(
      children: [
        Text('Title', style: context.titleLarge),
        SizedBox(height: 8),
        Text('Description', style: context.bodyMedium),
        SizedBox(height: 16),
        ElevatedButton(
          onPressed: () {},
          child: Text('Action'),
        ),
      ],
    ),
  ),
)
```

### Проверка темы
```dart
if (context.isDarkMode) {
  // Код для темной темы
} else {
  // Код для светлой темы
}
```

### Использование статусных цветов
```dart
Container(
  padding: EdgeInsets.all(8),
  decoration: BoxDecoration(
    color: context.successColor.withOpacity(0.1),
    borderRadius: BorderRadius.circular(8),
  ),
  child: Text(
    'Success message',
    style: TextStyle(color: context.successColor),
  ),
)
```

