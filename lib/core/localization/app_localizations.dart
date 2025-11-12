import 'package:flutter/material.dart';

/// Класс для работы с локализацией приложения
class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  // Общие
  String get appName => _getLocalizedValue('appName');
  String get welcome => _getLocalizedValue('welcome');
  String get loading => _getLocalizedValue('loading');
  String get error => _getLocalizedValue('error');
  String get success => _getLocalizedValue('success');
  String get cancel => _getLocalizedValue('cancel');
  String get confirm => _getLocalizedValue('confirm');
  String get save => _getLocalizedValue('save');
  String get delete => _getLocalizedValue('delete');
  String get edit => _getLocalizedValue('edit');
  String get create => _getLocalizedValue('create');
  String get search => _getLocalizedValue('search');
  String get filter => _getLocalizedValue('filter');
  String get settings => _getLocalizedValue('settings');
  String get logout => _getLocalizedValue('logout');
  String get login => _getLocalizedValue('login');
  String get email => _getLocalizedValue('email');
  String get password => _getLocalizedValue('password');
  String get name => _getLocalizedValue('name');
  String get description => _getLocalizedValue('description');
  String get submit => _getLocalizedValue('submit');
  String get back => _getLocalizedValue('back');
  String get next => _getLocalizedValue('next');
  String get previous => _getLocalizedValue('previous');
  String get close => _getLocalizedValue('close');
  String get open => _getLocalizedValue('open');
  String get yes => _getLocalizedValue('yes');
  String get no => _getLocalizedValue('no');
  String get ok => _getLocalizedValue('ok');

  // Кнопки
  String get primaryButton => _getLocalizedValue('primaryButton');
  String get outlinedButton => _getLocalizedValue('outlinedButton');
  String get textButton => _getLocalizedValue('textButton');

  // Сообщения
  String get welcomeMessage => _getLocalizedValue('welcomeMessage');
  String get designSystemExample => _getLocalizedValue('designSystemExample');

  // Ошибки
  String get errorOccurred => _getLocalizedValue('errorOccurred');
  String get networkError => _getLocalizedValue('networkError');
  String get serverError => _getLocalizedValue('serverError');
  String get unknownError => _getLocalizedValue('unknownError');

  // Валидация
  String get fieldRequired => _getLocalizedValue('fieldRequired');
  String get invalidEmail => _getLocalizedValue('invalidEmail');
  String get invalidPassword => _getLocalizedValue('invalidPassword');
  String get passwordTooShort => _getLocalizedValue('passwordTooShort');

  String _getLocalizedValue(String key) {
    return _localizedValues[locale.languageCode]?[key] ?? key;
  }

  static final Map<String, Map<String, String>> _localizedValues = {
    'en': {
      // Общие
      'appName': 'Admin Panel',
      'welcome': 'Welcome',
      'loading': 'Loading...',
      'error': 'Error',
      'success': 'Success',
      'cancel': 'Cancel',
      'confirm': 'Confirm',
      'save': 'Save',
      'delete': 'Delete',
      'edit': 'Edit',
      'create': 'Create',
      'search': 'Search',
      'filter': 'Filter',
      'settings': 'Settings',
      'logout': 'Logout',
      'login': 'Login',
      'email': 'Email',
      'password': 'Password',
      'name': 'Name',
      'description': 'Description',
      'submit': 'Submit',
      'back': 'Back',
      'next': 'Next',
      'previous': 'Previous',
      'close': 'Close',
      'open': 'Open',
      'yes': 'Yes',
      'no': 'No',
      'ok': 'OK',
      // Кнопки
      'primaryButton': 'Primary Button',
      'outlinedButton': 'Outlined Button',
      'textButton': 'Text Button',
      // Сообщения
      'welcomeMessage': 'Welcome to Admin Panel',
      'designSystemExample': 'This is an example of using the design system',
      // Ошибки
      'errorOccurred': 'An error occurred',
      'networkError': 'Network error',
      'serverError': 'Server error',
      'unknownError': 'Unknown error',
      // Валидация
      'fieldRequired': 'This field is required',
      'invalidEmail': 'Invalid email address',
      'invalidPassword': 'Invalid password',
      'passwordTooShort': 'Password must be at least 8 characters',
    },
    'ru': {
      // Общие
      'appName': 'Панель администратора',
      'welcome': 'Добро пожаловать',
      'loading': 'Загрузка...',
      'error': 'Ошибка',
      'success': 'Успешно',
      'cancel': 'Отмена',
      'confirm': 'Подтвердить',
      'save': 'Сохранить',
      'delete': 'Удалить',
      'edit': 'Редактировать',
      'create': 'Создать',
      'search': 'Поиск',
      'filter': 'Фильтр',
      'settings': 'Настройки',
      'logout': 'Выйти',
      'login': 'Войти',
      'email': 'Email',
      'password': 'Пароль',
      'name': 'Имя',
      'description': 'Описание',
      'submit': 'Отправить',
      'back': 'Назад',
      'next': 'Далее',
      'previous': 'Назад',
      'close': 'Закрыть',
      'open': 'Открыть',
      'yes': 'Да',
      'no': 'Нет',
      'ok': 'ОК',
      // Кнопки
      'primaryButton': 'Основная кнопка',
      'outlinedButton': 'Контурная кнопка',
      'textButton': 'Текстовая кнопка',
      // Сообщения
      'welcomeMessage': 'Добро пожаловать в панель администратора',
      'designSystemExample': 'Это пример использования дизайн-системы',
      // Ошибки
      'errorOccurred': 'Произошла ошибка',
      'networkError': 'Ошибка сети',
      'serverError': 'Ошибка сервера',
      'unknownError': 'Неизвестная ошибка',
      // Валидация
      'fieldRequired': 'Это поле обязательно',
      'invalidEmail': 'Неверный email адрес',
      'invalidPassword': 'Неверный пароль',
      'passwordTooShort': 'Пароль должен содержать минимум 8 символов',
    },
  };
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return ['en', 'ru'].contains(locale.languageCode);
  }

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

