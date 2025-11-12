import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'core/di/injection_container.dart' as di;
import 'core/theme/app_theme.dart';
import 'core/theme/app_text_styles.dart';
import 'core/theme/color_helpers.dart';
import 'core/localization/app_localizations.dart';
import 'core/localization/app_locale.dart';
import 'core/localization/locale_extensions.dart';
import 'core/localization/locale_helper.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.configureDependencies();
  runApp(const MyApp());
}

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
    if (mounted) {
      setState(() {
        _locale = locale;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Admin Panel',
      debugShowCheckedModeBanner: false, // Убираем флажок DEBUG
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,

      // Локализация
      locale: _locale,
      supportedLocales: AppLocale.supportedLocales,
      localizationsDelegates: [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],

      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.appName),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.l10n.welcomeMessage,
              style: AppTextStyles.headlineMedium.copyWith(
                color: ColorHelpers.textPrimaryColor(context),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              context.l10n.designSystemExample,
              style: AppTextStyles.bodyMedium.copyWith(
                color: ColorHelpers.textSecondaryColor(context),
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {},
              child: Text(context.l10n.primaryButton),
            ),
            const SizedBox(height: 8),
            OutlinedButton(
              onPressed: () {},
              child: Text(context.l10n.outlinedButton),
            ),
            const SizedBox(height: 8),
            TextButton(
              onPressed: () {},
              child: Text(context.l10n.textButton),
            ),
            const SizedBox(height: 24),
            Text(
              'Current locale: ${context.locale.languageCode}',
              style: AppTextStyles.bodySmall.copyWith(
                color: ColorHelpers.textTertiaryColor(context),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
