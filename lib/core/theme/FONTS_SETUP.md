# Настройка кастомных шрифтов

## Шаг 1: Добавьте шрифты в проект

1. Создайте папку `fonts` в корне проекта (на том же уровне, что и `lib`, `android`, `ios`):
   ```
   AdminPanel/
   ├── fonts/
   │   ├── Inter-Regular.ttf
   │   ├── Inter-Medium.ttf
   │   ├── Inter-SemiBold.ttf
   │   ├── Inter-Bold.ttf
   │   └── RobotoMono-Regular.ttf
   ├── lib/
   ├── android/
   └── ...
   ```

2. Скачайте нужные шрифты (например, с [Google Fonts](https://fonts.google.com/))

## Шаг 2: Обновите `pubspec.yaml`

Добавьте секцию `fonts` в `pubspec.yaml`:

```yaml
flutter:
  uses-material-design: true
  
  fonts:
    - family: Inter
      fonts:
        - asset: fonts/Inter-Regular.ttf
          weight: 400
        - asset: fonts/Inter-Medium.ttf
          weight: 500
        - asset: fonts/Inter-SemiBold.ttf
          weight: 600
        - asset: fonts/Inter-Bold.ttf
          weight: 700
    
    - family: RobotoMono
      fonts:
        - asset: fonts/RobotoMono-Regular.ttf
          weight: 400
        - asset: fonts/RobotoMono-Medium.ttf
          weight: 500
        - asset: fonts/RobotoMono-Bold.ttf
          weight: 700
```

## Шаг 3: Обновите названия шрифтов в `app_fonts.dart`

Откройте `lib/core/theme/app_fonts.dart` и измените названия шрифтов на те, которые вы указали в `pubspec.yaml`:

```dart
class AppFonts {
  static const String primary = 'Inter';        // Основной шрифт
  static const String secondary = 'Inter';      // Для заголовков
  static const String monospace = 'RobotoMono'; // Моноширинный
  static const String decorative = 'Inter';     // Декоративный
}
```

**Важно:** Названия должны точно совпадать с `family` в `pubspec.yaml`!

## Шаг 4: Запустите `flutter pub get`

```bash
flutter pub get
```

## Шаг 5: Перезапустите приложение

Полностью перезапустите приложение (не hot reload), чтобы шрифты загрузились:
- В VS Code/Android Studio: Stop и Run
- Или используйте `flutter run`

## Примеры популярных шрифтов

### Inter (рекомендуется)
```yaml
fonts:
  - family: Inter
    fonts:
      - asset: fonts/Inter-Regular.ttf
      - asset: fonts/Inter-Medium.ttf
        weight: 500
      - asset: fonts/Inter-SemiBold.ttf
        weight: 600
      - asset: fonts/Inter-Bold.ttf
        weight: 700
```

### Roboto
```yaml
fonts:
  - family: Roboto
    fonts:
      - asset: fonts/Roboto-Regular.ttf
      - asset: fonts/Roboto-Medium.ttf
        weight: 500
      - asset: fonts/Roboto-Bold.ttf
        weight: 700
```

### Poppins
```yaml
fonts:
  - family: Poppins
    fonts:
      - asset: fonts/Poppins-Regular.ttf
      - asset: fonts/Poppins-Medium.ttf
        weight: 500
      - asset: fonts/Poppins-SemiBold.ttf
        weight: 600
      - asset: fonts/Poppins-Bold.ttf
        weight: 700
```

### Montserrat
```yaml
fonts:
  - family: Montserrat
    fonts:
      - asset: fonts/Montserrat-Regular.ttf
      - asset: fonts/Montserrat-Medium.ttf
        weight: 500
      - asset: fonts/Montserrat-SemiBold.ttf
        weight: 600
      - asset: fonts/Montserrat-Bold.ttf
        weight: 700
```

## Использование в коде

После настройки шрифты будут автоматически применяться ко всем стилям в `AppTextStyles`:

```dart
// Автоматически использует кастомный шрифт
Text('Title', style: AppTextStyles.headlineMedium)

// Или через расширения контекста
Text('Title', style: context.headlineMedium)

// Моноширинный шрифт для кода
Text('const code = 123;', style: AppTextStyles.monospace)
```

## Проверка

Чтобы убедиться, что шрифты загружены, используйте:

```dart
Text(
  'Test Font',
  style: TextStyle(
    fontFamily: AppFonts.primary,
    fontSize: 20,
  ),
)
```

Если шрифт не загрузился, Flutter использует системный шрифт по умолчанию.

## Troubleshooting

1. **Шрифты не применяются:**
   - Убедитесь, что названия в `app_fonts.dart` совпадают с `family` в `pubspec.yaml`
   - Проверьте пути к файлам шрифтов
   - Выполните полный перезапуск приложения

2. **Ошибка "Font not found":**
   - Проверьте, что файлы шрифтов находятся в папке `fonts/`
   - Убедитесь, что пути в `pubspec.yaml` правильные
   - Запустите `flutter clean` и `flutter pub get`

3. **Шрифты работают только частично:**
   - Убедитесь, что все нужные веса (weights) шрифтов добавлены
   - Проверьте, что файлы шрифтов содержат нужные веса

