# Локализация (i18n)

Система локализации для поддержки нескольких языков в приложении.

## Структура

- `app_localizations.dart` - Основной класс локализации с переводами
- `app_locale.dart` - Константы поддерживаемых локалей
- `locale_extensions.dart` - Расширения для удобного доступа к локализации
- `locale_helper.dart` - Helper для управления локалью (сохранение/загрузка)

## Поддерживаемые языки

- **Английский** (en) - по умолчанию
- **Русский** (ru)

## Использование

### Базовое использование

```dart
import 'package:admin_panel/core/localization/locale_extensions.dart';

// В виджете
Text(context.l10n.welcome)
Text(context.l10n.appName)
```

### Доступные методы локализации

```dart
// Общие
context.l10n.appName
context.l10n.welcome
context.l10n.loading
context.l10n.error
context.l10n.success

// Действия
context.l10n.save
context.l10n.delete
context.l10n.edit
context.l10n.create
context.l10n.cancel
context.l10n.confirm

// Формы
context.l10n.email
context.l10n.password
context.l10n.name
context.l10n.description

// Кнопки
context.l10n.primaryButton
context.l10n.outlinedButton
context.l10n.textButton

// Ошибки
context.l10n.errorOccurred
context.l10n.networkError
context.l10n.serverError

// Валидация
context.l10n.fieldRequired
context.l10n.invalidEmail
context.l10n.invalidPassword
```

### Проверка текущей локали

```dart
// Получить текущую локаль
final locale = context.locale;

// Проверить язык
if (context.isRussian) {
  // Код для русского языка
}

if (context.isEnglish) {
  // Код для английского языка
}
```

### Управление локалью

```dart
import 'package:admin_panel/core/localization/locale_helper.dart';

// Получить сохраненную локаль
final savedLocale = await LocaleHelper.getSavedLocale();

// Сохранить локаль
await LocaleHelper.saveLocale(Locale('ru', 'RU'));

// Получить системную локаль
final systemLocale = LocaleHelper.getSystemLocale();

// Получить локаль приложения (сначала сохраненная, потом системная)
final appLocale = await LocaleHelper.getAppLocale();

// Переключить локаль
final newLocale = await LocaleHelper.toggleLocale(currentLocale);

// Установить локаль
await LocaleHelper.setLocale(Locale('en', 'US'));
```

## Пример виджета для переключения языка

```dart
import 'package:flutter/material.dart';
import 'package:admin_panel/core/localization/locale_extensions.dart';
import 'package:admin_panel/core/localization/app_locale.dart';
import 'package:admin_panel/core/localization/locale_helper.dart';

class LanguageSwitcher extends StatelessWidget {
  const LanguageSwitcher({super.key});

  @override
  Widget build(BuildContext context) {
    return DropdownButton<Locale>(
      value: context.locale,
      items: AppLocale.supportedLocales.map((locale) {
        return DropdownMenuItem<Locale>(
          value: locale,
          child: Text(AppLocale.getLanguageName(locale)),
        );
      }).toList(),
      onChanged: (Locale? newLocale) async {
        if (newLocale != null) {
          await LocaleHelper.setLocale(newLocale);
          // Перезапустить приложение для применения изменений
          // Или использовать StatefulWidget с setState
        }
      },
    );
  }
}
```

## Добавление нового языка

### Шаг 1: Добавить локаль в `app_locale.dart`

```dart
static const Locale german = Locale('de', 'DE');

static const List<Locale> supportedLocales = [
  english,
  russian,
  german, // Добавить новую локаль
];

static String getLanguageName(Locale locale) {
  switch (locale.languageCode) {
    case 'de':
      return 'Deutsch';
    // ...
  }
}
```

### Шаг 2: Добавить переводы в `app_localizations.dart`

```dart
static final Map<String, Map<String, String>> _localizedValues = {
  'en': { /* ... */ },
  'ru': { /* ... */ },
  'de': {  // Добавить новый язык
    'appName': 'Admin Panel',
    'welcome': 'Willkommen',
    // ... остальные переводы
  },
};
```

### Шаг 3: Обновить `isSupported` в делегате

```dart
@override
bool isSupported(Locale locale) {
  return ['en', 'ru', 'de'].contains(locale.languageCode);
}
```

## Настройка в MaterialApp

Локализация уже настроена в `main.dart`:

```dart
MaterialApp(
  locale: const Locale('ru', 'RU'), // Текущая локаль
  supportedLocales: AppLocale.supportedLocales,
  localizationsDelegates: [
    AppLocalizations.delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ],
  // ...
)
```

## Динамическое переключение языка

Для динамического переключения языка без перезапуска приложения используйте `StatefulWidget`:

```dart
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  Locale _locale = AppLocale.english;

  @override
  void initState() {
    super.initState();
    _loadLocale();
  }

  Future<void> _loadLocale() async {
    final locale = await LocaleHelper.getAppLocale();
    setState(() {
      _locale = locale;
    });
  }

  void _changeLocale(Locale locale) async {
    await LocaleHelper.setLocale(locale);
    setState(() {
      _locale = locale;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      locale: _locale,
      supportedLocales: AppLocale.supportedLocales,
      localizationsDelegates: [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      // ...
    );
  }
}
```

## Лучшие практики

1. **Всегда используйте локализацию** - не хардкодите строки в коде
2. **Используйте расширения контекста** - `context.l10n.*` вместо прямого доступа
3. **Сохраняйте выбор пользователя** - используйте `LocaleHelper` для сохранения
4. **Проверяйте наличие перевода** - если перевода нет, показывается ключ
5. **Добавляйте новые ключи** - при добавлении нового текста добавляйте его во все языки

## Troubleshooting

### Переводы не применяются
- Убедитесь, что `localizationsDelegates` добавлены в `MaterialApp`
- Проверьте, что локаль поддерживается в `isSupported`
- Перезапустите приложение полностью (не hot reload)

### Ошибка "No MaterialLocalizations found"
- Добавьте `GlobalMaterialLocalizations.delegate` в `localizationsDelegates`
- Убедитесь, что `flutter_localizations` добавлен в `pubspec.yaml`

### Локаль не сохраняется
- Проверьте права доступа к `SharedPreferences`
- Убедитесь, что `LocaleHelper.saveLocale()` вызывается

