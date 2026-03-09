import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/location_provider.dart';
import '../../../core/providers/notification_provider.dart';
import '../../../core/providers/onboarding_provider.dart';
import '../../../core/providers/prayer_provider.dart';
import '../../../data/services/workmanager_service.dart';
import '../../../l10n/app_localizations.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  String _calculationMethod = 'MWL';
  String _madhab = 'Shafi';
  bool _requestNotifications = true;
  bool _isSaving = false;

  static const _methods = {
    'MWL': 'Muslim World League',
    'ISNA': 'ISNA',
    'EGYPT': 'Egypt',
    'MAKKAH': 'Makkah',
    'KARACHI': 'Karachi',
    'DUBAI': 'Dubai',
    'QATAR': 'Qatar',
    'KUWAIT': 'Kuwait',
    'SINGAPORE': 'Singapore',
  };

  @override
  Widget build(BuildContext context) {
    final settings = ref.watch(settingsProvider);
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.onboardingTitle)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(l10n.onboardingSubtitle),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.onboardingCalcMethod),
                  const SizedBox(height: 8),
                  DropdownButtonFormField<String>(
                    initialValue: _calculationMethod,
                    items: _methods.entries
                        .map((e) => DropdownMenuItem(value: e.key, child: Text(e.value)))
                        .toList(),
                    onChanged: (value) {
                      if (value == null) return;
                      setState(() => _calculationMethod = value);
                    },
                  ),
                  const SizedBox(height: 12),
                  Text(l10n.onboardingMadhab),
                  const SizedBox(height: 8),
                  SegmentedButton<String>(
                    segments: const [
                      ButtonSegment(value: 'Shafi', label: Text('Shafi')),
                      ButtonSegment(value: 'Hanafi', label: Text('Hanafi')),
                    ],
                    selected: {_madhab},
                    onSelectionChanged: (value) => setState(() => _madhab = value.first),
                    showSelectedIcon: false,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.location_on_outlined),
                  title: Text(l10n.onboardingLocation),
                  subtitle: Text(l10n.onboardingLocationSub),
                  trailing: FilledButton.tonal(
                    onPressed: () async {
                      final messenger = ScaffoldMessenger.of(context);
                      ref.invalidate(currentLocationProvider);
                      await ref.read(currentLocationProvider.future);
                      if (mounted) {
                        messenger.showSnackBar(
                          SnackBar(content: Text(l10n.locationUpdated)),
                        );
                      }
                    },
                    child: Text(l10n.onboardingActivate),
                  ),
                ),
                SwitchListTile(
                  secondary: const Icon(Icons.notifications_outlined),
                  title: Text(l10n.onboardingNotification),
                  subtitle: Text(l10n.onboardingNotificationSub),
                  value: _requestNotifications,
                  onChanged: (value) => setState(() => _requestNotifications = value),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          FilledButton.icon(
            onPressed: _isSaving
                ? null
                : () async {
                    setState(() => _isSaving = true);
                    final messenger = ScaffoldMessenger.of(context);
                    final updated = settings.copyWith(
                      calculationMethod: _calculationMethod,
                      madhab: _madhab,
                    );
                    ref.read(settingsProvider.notifier).state = updated;
                    await SettingsPersistence.saveSettings(updated);

                    if (_requestNotifications) {
                      await ref.read(notificationServiceProvider).requestPermissions();
                    }

                    ref.invalidate(todayPrayerTimesProvider);
                    ref.invalidate(schedulePrayerNotificationsProvider);

                    await ref.read(onboardingRepositoryProvider).setCompleted(true);
                    ref.invalidate(onboardingCompletedProvider);

                    if (mounted) {
                      messenger.showSnackBar(
                        SnackBar(content: Text(l10n.onboardingComplete)),
                      );
                      setState(() => _isSaving = false);
                    }
                  },
            icon: _isSaving
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.check_circle_outline),
            label: Text(l10n.onboardingStart),
          ),
        ],
      ),
    );
  }
}
