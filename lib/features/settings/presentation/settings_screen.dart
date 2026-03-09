import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/locale_provider.dart';
import '../../../core/providers/location_provider.dart';
import '../../../core/providers/notification_provider.dart';
import '../../../core/providers/prayer_provider.dart';
import '../../../core/providers/theme_mode_provider.dart';
import '../../../data/services/workmanager_service.dart';
import '../../../l10n/app_localizations.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);
    final themeMode = ref.watch(themeModeProvider);
    final locationAsync = ref.watch(currentLocationProvider);
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.settingsTitle),
      ),
      body: ListView(
        children: [
          // F-012: Prayer Time Configuration
          _SectionHeader(title: l10n.prayerTimes),
          ListTile(
            leading: const Icon(Icons.calculate),
            title: Text(
              l10n.calculationMethod,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            subtitle: Text(
              settings.calculationMethod,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            onTap: () => _showCalculationMethodDialog(context, ref),
          ),
          ListTile(
            leading: const Icon(Icons.menu_book),
            title: Text(l10n.madhab),
            subtitle: Text(settings.madhab),
            onTap: () => _showMadhabDialog(context, ref),
          ),
          const Divider(),

          // F-013: Notification Settings
          _SectionHeader(title: l10n.notifications),
          ...['fajr', 'dhuhr', 'asr', 'maghrib', 'isha'].map((prayer) {
            final prayerNames = {
              'fajr': l10n.fajr,
              'dhuhr': l10n.dhuhr,
              'asr': l10n.asr,
              'maghrib': l10n.maghrib,
              'isha': l10n.isha,
            };
            return SwitchListTile(
              secondary: const Icon(Icons.notifications),
              title: Text(
                l10n.notificationFor(prayerNames[prayer]!),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              value: settings.notifEnabled[prayer] ?? true,
              onChanged: (value) {
                final newNotifEnabled =
                    Map<String, bool>.from(settings.notifEnabled);
                newNotifEnabled[prayer] = value;

                final newSettings =
                    settings.copyWith(notifEnabled: newNotifEnabled);
                ref.read(settingsProvider.notifier).state = newSettings;
                SettingsPersistence.saveSettings(newSettings);

                // Reschedule notifications immediately
                ref.invalidate(todayPrayerTimesProvider);
                ref.invalidate(schedulePrayerNotificationsProvider);
              },
            );
          }),
          ListTile(
            leading: const Icon(Icons.notification_important),
            title: Text(l10n.testNotification),
            subtitle: Text(
              l10n.testNotificationSubtitle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            onTap: () async {
              final service = ref.read(notificationServiceProvider);
              await service.showTestNotification();
              ref.invalidate(schedulePrayerNotificationsProvider);
              final pendingCount = await service.getPendingNotificationCount();

              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      '${l10n.testNotificationSent} · pending: $pendingCount',
                    ),
                  ),
                );
              }
            },
          ),
          const Divider(),

          // F-014: Theme Settings
          _SectionHeader(title: l10n.appearance),
          ListTile(
            leading: const Icon(Icons.brightness_6),
            title: Text(l10n.theme),
            subtitle: Text(_getThemeModeLabel(themeMode, l10n)),
            onTap: () => _showThemeModeDialog(context, ref),
          ),
          SwitchListTile(
            secondary: const Icon(Icons.nightlight_round),
            title: Text(l10n.ramadanAutoMode),
            subtitle: Text(
              l10n.ramadanAutoModeSubtitle,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            value: settings.isRamadanMode,
            onChanged: (value) {
              final newSettings = settings.copyWith(isRamadanMode: value);
              ref.read(settingsProvider.notifier).state = newSettings;
              SettingsPersistence.saveSettings(newSettings);
            },
          ),
          const Divider(),

          // Language Settings
          _SectionHeader(title: l10n.language),
          ListTile(
            leading: const Icon(Icons.language),
            title: Text(l10n.language),
            subtitle: Text(
              ref.watch(localeProvider).languageCode == 'id'
                  ? l10n.languageId
                  : l10n.languageEn,
            ),
            onTap: () => _showLanguageDialog(context, ref),
          ),
          const Divider(),

          // F-015: Location Settings — uses GPS, not stale settings.city
          _SectionHeader(title: l10n.location),
          ListTile(
            leading: const Icon(Icons.location_on),
            title: Text(l10n.currentLocation),
            subtitle: Text(
              locationAsync.when(
                data: (loc) => loc.city,
                loading: () => l10n.loading,
                error: (e, st) => settings.city,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            trailing: IconButton(
              icon: const Icon(Icons.refresh),
              onPressed: () {
                ref.read(manualLocationProvider.notifier).state = null;
                ref.invalidate(currentLocationProvider);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(l10n.reloadingLocation)),
                );
              },
            ),
          ),
          const Divider(),

          // About Section
          _SectionHeader(title: l10n.about),
          ListTile(
            leading: const Icon(Icons.info),
            title: Text(l10n.appVersion),
            subtitle: const Text('1.0.0'),
          ),
          ListTile(
            leading: const Icon(Icons.code),
            title: Text(l10n.openSource),
            subtitle: const Text('github.com/hammamaja/ayosalat'),
          ),
        ],
      ),
    );
  }

  String _getThemeModeLabel(ThemeMode mode, AppLocalizations l10n) {
    switch (mode) {
      case ThemeMode.light:
        return l10n.themeLight;
      case ThemeMode.dark:
        return l10n.themeDark;
      case ThemeMode.system:
        return l10n.themeSystem;
    }
  }

  void _showCalculationMethodDialog(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final methods = {
      'MWL': 'Muslim World League',
      'ISNA': 'ISNA',
      'EGYPT': 'Egyptian General Authority',
      'MAKKAH': 'Umm al-Qura (Makkah)',
      'KARACHI': 'Univ. Karachi',
      'DUBAI': 'Dubai',
      'QATAR': 'Qatar',
      'KUWAIT': 'Kuwait',
      'SINGAPORE': 'Singapore',
    };

    showDialog(
      context: context,
      builder: (dialogCtx) {
        String selected = ref.read(settingsProvider).calculationMethod;
        return StatefulBuilder(
          builder: (context, setState) => AlertDialog(
            title: Text(l10n.selectCalculationMethod),
            content: SingleChildScrollView(
              child: RadioGroup<String>(
                groupValue: selected,
                onChanged: (value) {
                  if (value == null) return;
                  setState(() => selected = value);
                  final settings = ref.read(settingsProvider);
                  final newSettings =
                      settings.copyWith(calculationMethod: value);
                  ref.read(settingsProvider.notifier).state = newSettings;
                  SettingsPersistence.saveSettings(newSettings);
                  ref.invalidate(todayPrayerTimesProvider);
                  Navigator.pop(dialogCtx);
                },
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: methods.entries.map((entry) {
                    return RadioListTile<String>(
                      title: Text(
                        entry.value,
                        style: const TextStyle(fontSize: 14),
                      ),
                      value: entry.key,
                      dense: true,
                    );
                  }).toList(),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  void _showMadhabDialog(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    showDialog(
      context: context,
      builder: (dialogCtx) {
        String selected = ref.read(settingsProvider).madhab;
        return StatefulBuilder(
          builder: (context, setState) => AlertDialog(
            title: Text(l10n.selectMadhab),
            content: RadioGroup<String>(
              groupValue: selected,
              onChanged: (value) {
                if (value == null) return;
                setState(() => selected = value);
                final settings = ref.read(settingsProvider);
                final newSettings = settings.copyWith(madhab: value);
                ref.read(settingsProvider.notifier).state = newSettings;
                SettingsPersistence.saveSettings(newSettings);
                ref.invalidate(todayPrayerTimesProvider);
                Navigator.pop(dialogCtx);
              },
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: ['Shafi', 'Hanafi'].map((madhab) {
                  return RadioListTile<String>(
                    title: Text(madhab),
                    value: madhab,
                  );
                }).toList(),
              ),
            ),
          ),
        );
      },
    );
  }

  void _showThemeModeDialog(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    showDialog(
      context: context,
      builder: (dialogCtx) {
        ThemeMode selected = ref.read(themeModeProvider);
        return StatefulBuilder(
          builder: (context, setState) => AlertDialog(
            title: Text(l10n.selectTheme),
            content: RadioGroup<ThemeMode>(
              groupValue: selected,
              onChanged: (value) {
                if (value == null) return;
                ref.read(themeModeProvider.notifier).state = value;
                Navigator.pop(dialogCtx);
              },
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  RadioListTile<ThemeMode>(
                    title: Text(l10n.themeLight),
                    value: ThemeMode.light,
                  ),
                  RadioListTile<ThemeMode>(
                    title: Text(l10n.themeDark),
                    value: ThemeMode.dark,
                  ),
                  RadioListTile<ThemeMode>(
                    title: Text(l10n.themeSystem),
                    value: ThemeMode.system,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void _showLanguageDialog(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final currentLocale = ref.read(localeProvider);

    showDialog(
      context: context,
      builder: (dialogCtx) {
        String selected = currentLocale.languageCode;
        return StatefulBuilder(
          builder: (context, setState) => AlertDialog(
            title: Text(l10n.selectLanguage),
            content: RadioGroup<String>(
              groupValue: selected,
              onChanged: (value) {
                if (value == null) return;
                ref.read(localeProvider.notifier).setLocale(Locale(value));
                Navigator.pop(dialogCtx);
              },
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  RadioListTile<String>(
                    title: const Text('🇮🇩 Bahasa Indonesia'),
                    value: 'id',
                  ),
                  RadioListTile<String>(
                    title: const Text('🇬🇧 English'),
                    value: 'en',
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Text(
        title,
        style: theme.textTheme.titleSmall?.copyWith(
          color: theme.colorScheme.primary,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
