import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/providers/prayer_provider.dart';
import '../../../../core/utils/page_transitions.dart';
import '../../../../data/models/prayer_time.dart';
import '../../../../l10n/app_localizations.dart';

class PrayerTimesList extends ConsumerWidget {
  const PrayerTimesList({super.key, required this.prayerTimes});

  final PrayerTime prayerTimes;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final timeFormat = DateFormat('HH:mm');
    final l10n = AppLocalizations.of(context);

    final prayers = [
      _PrayerItem(
        name: l10n.fajr,
        time: prayerTimes.fajr,
        icon: Icons.wb_twilight,
      ),
      _PrayerItem(
        name: l10n.dhuhr,
        time: prayerTimes.dhuhr,
        icon: Icons.wb_sunny,
      ),
      _PrayerItem(
        name: l10n.asr,
        time: prayerTimes.asr,
        icon: Icons.wb_cloudy,
      ),
      _PrayerItem(
        name: l10n.maghrib,
        time: prayerTimes.maghrib,
        icon: Icons.wb_twilight,
      ),
      _PrayerItem(
        name: l10n.isha,
        time: prayerTimes.isha,
        icon: Icons.nights_stay,
      ),
    ];

    return SizedBox(
      height: 150,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: prayers.length,
        separatorBuilder: (context, index) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final prayer = prayers[index];
          final status = ref.watch(prayerStatusProvider(prayer.time));

          return StaggeredEntrance(
            index: index,
            child: _PrayerCard(
              name: prayer.name,
              time: timeFormat.format(prayer.time),
              icon: prayer.icon,
              status: status,
            ),
          );
        },
      ),
    );
  }
}

class _PrayerItem {
  const _PrayerItem({
    required this.name,
    required this.time,
    required this.icon,
  });

  final String name;
  final DateTime time;
  final IconData icon;
}

class _PrayerCard extends StatelessWidget {
  const _PrayerCard({
    required this.name,
    required this.time,
    required this.icon,
    required this.status,
  });

  final String name;
  final String time;
  final IconData icon;
  final PrayerStatus status;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isCurrent = status == PrayerStatus.current;
    final isPassed = status == PrayerStatus.passed;

    return SizedBox(
      width: 100,
      child: Card(
        elevation: isCurrent ? 4 : 1,
        color: isCurrent
            ? theme.colorScheme.primaryContainer
            : isPassed
                ? theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.5)
                : null,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                color: isCurrent
                    ? theme.colorScheme.primary
                    : isPassed
                        ? theme.colorScheme.onSurface.withValues(alpha: 0.4)
                        : theme.colorScheme.primary,
                size: 28,
              ),
              const SizedBox(height: 6),
              Text(
                name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.labelMedium?.copyWith(
                  fontWeight: isCurrent ? FontWeight.bold : FontWeight.w500,
                  color: isPassed
                      ? theme.colorScheme.onSurface.withValues(alpha: 0.4)
                      : null,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                time,
                style: theme.textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                  fontFeatures: [const FontFeature.tabularFigures()],
                  color: isPassed
                      ? theme.colorScheme.onSurface.withValues(alpha: 0.4)
                      : null,
                ),
              ),
              const SizedBox(height: 6),
              _StatusIndicator(status: status),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatusIndicator extends StatelessWidget {
  const _StatusIndicator({required this.status});

  final PrayerStatus status;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    switch (status) {
      case PrayerStatus.passed:
        return Icon(
          Icons.check_circle,
          size: 16,
          color: theme.colorScheme.onSurface.withValues(alpha: 0.3),
        );
      case PrayerStatus.current:
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
          decoration: BoxDecoration(
            color: theme.colorScheme.primary,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            AppLocalizations.of(context).statusNow,
            style: theme.textTheme.labelSmall?.copyWith(
              color: theme.colorScheme.onPrimary,
              fontWeight: FontWeight.bold,
            ),
          ),
        );
      case PrayerStatus.upcoming:
        return Icon(
          Icons.schedule,
          size: 16,
          color: theme.colorScheme.primary.withValues(alpha: 0.6),
        );
    }
  }
}
