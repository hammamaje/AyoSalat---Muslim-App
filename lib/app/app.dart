import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/extensions/datetime_extensions.dart';
import '../core/providers/locale_provider.dart';
import '../core/providers/location_provider.dart';
import '../core/providers/onboarding_provider.dart';
import '../core/providers/theme_mode_provider.dart';
import '../core/themes/app_theme.dart';
import '../features/onboarding/presentation/onboarding_screen.dart';
import '../l10n/app_localizations.dart';
import 'router.dart';

class AyoSalatApp extends ConsumerWidget {
  const AyoSalatApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final onboardingAsync = ref.watch(onboardingCompletedProvider);
    final appThemeMode = ref.watch(themeModeProvider);
    final settings = ref.watch(settingsProvider);
    final router = ref.watch(appRouterProvider);
    final locale = ref.watch(localeProvider);
    final isRamadanTheme = settings.isRamadanMode && DateTime.now().isRamadan;

    // Shared localization delegates
    const localizationDelegates = [
      AppLocalizations.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
    ];
    const supportedLocales = [Locale('id'), Locale('en')];

    return onboardingAsync.when(
      loading: () => MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        locale: locale,
        localizationsDelegates: localizationDelegates,
        supportedLocales: supportedLocales,
        home: const Scaffold(
          body: Center(child: CircularProgressIndicator()),
        ),
      ),
      error: (err, _) => MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        locale: locale,
        localizationsDelegates: localizationDelegates,
        supportedLocales: supportedLocales,
        home: const OnboardingScreen(),
      ),
      data: (completed) {
        if (!completed) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light,
            darkTheme: AppTheme.dark,
            locale: locale,
            localizationsDelegates: localizationDelegates,
            supportedLocales: supportedLocales,
            home: const OnboardingScreen(),
          );
        }

        return MaterialApp.router(
          title: 'AyoSalat',
          debugShowCheckedModeBanner: false,
          theme: isRamadanTheme ? AppTheme.ramadan : AppTheme.light,
          darkTheme: isRamadanTheme ? AppTheme.ramadan : AppTheme.dark,
          themeMode: isRamadanTheme ? ThemeMode.dark : appThemeMode,
          locale: locale,
          localizationsDelegates: localizationDelegates,
          supportedLocales: supportedLocales,
          routerConfig: router,
        );
      },
    );
  }
}
