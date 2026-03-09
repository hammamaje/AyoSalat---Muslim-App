import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/extensions/datetime_extensions.dart';
import '../../../core/providers/location_provider.dart';
import '../../../core/providers/prayer_provider.dart';
import '../../../core/utils/page_transitions.dart';
import '../../../data/models/hadith.dart';
import '../../../l10n/app_localizations.dart';
import 'widgets/countdown_card.dart';
import 'widgets/hadith_card.dart';
import 'widgets/header_card.dart';
import 'widgets/prayer_times_list.dart';
import 'widgets/ramadan_banner.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locationAsync = ref.watch(currentLocationProvider);
    final prayerTimesAsync = ref.watch(todayPrayerTimesProvider);
    final locale = Localizations.localeOf(context).languageCode;
    final now = DateTime.now();
    final isRamadan = now.isRamadan;
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            ref.invalidate(currentLocationProvider);
            ref.invalidate(todayPrayerTimesProvider);
          },
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // F-001: Header (Date + Location)
                StaggeredEntrance(
                  index: 0,
                  child: locationAsync.when(
                    data: (location) => HeaderCard(
                      gregorianDate: DateFormat(
                        'EEEE, d MMMM yyyy',
                        locale == 'en' ? 'en_US' : 'id_ID',
                      ).format(now),
                      hijriDate: now.toHijriLabel(),
                      city: location.city,
                    ),
                    loading: () => HeaderCard(
                      gregorianDate: l10n.loading,
                      hijriDate: '',
                      city: l10n.loading,
                    ),
                    error: (error, stackTrace) => HeaderCard(
                      gregorianDate: l10n.error,
                      hijriDate: '',
                      city: l10n.cannotLoadLocation,
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // F-002: Countdown to Next Prayer
                StaggeredEntrance(
                  index: 1,
                  child: prayerTimesAsync.when(
                    data: (prayerTimes) =>
                        CountdownCard(prayerTimes: prayerTimes),
                    loading: () => const Center(
                      child: Padding(
                        padding: EdgeInsets.all(48.0),
                        child: CircularProgressIndicator(),
                      ),
                    ),
                    error: (error, _) => Card(
                      child: Padding(
                        padding: const EdgeInsets.all(24.0),
                        child: Text('${l10n.error}: $error'),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // F-003: 5 Prayer Times List
                StaggeredEntrance(
                  index: 2,
                  child: prayerTimesAsync.when(
                    data: (prayerTimes) =>
                        PrayerTimesList(prayerTimes: prayerTimes),
                    loading: () => const SizedBox.shrink(),
                    error: (err, _) => const SizedBox.shrink(),
                  ),
                ),
                const SizedBox(height: 16),

                // F-004: Ramadan Banner
                if (isRamadan)
                  StaggeredEntrance(
                    index: 3,
                    child: prayerTimesAsync.when(
                      data: (prayerTimes) => RamadanBanner(
                        imsakTime: prayerTimes.imsak,
                        iftarTime: prayerTimes.maghrib,
                      ),
                      loading: () => const SizedBox.shrink(),
                      error: (err, _) => const SizedBox.shrink(),
                    ),
                  ),
                if (isRamadan) const SizedBox(height: 16),

                // F-005: Daily Hadith
                StaggeredEntrance(
                  index: isRamadan ? 4 : 3,
                  child: HadithCard(hadith: Hadith.getDailyHadith(now)),
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
