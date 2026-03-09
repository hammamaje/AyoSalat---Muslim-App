import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/providers/prayer_provider.dart';
import '../../../../core/utils/countdown_formatter.dart';
import '../../../../data/models/prayer_time.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../shared/widgets/islamic_card.dart';

class CountdownCard extends ConsumerStatefulWidget {
  const CountdownCard({super.key, required this.prayerTimes});

  final PrayerTime prayerTimes;

  @override
  ConsumerState<CountdownCard> createState() => _CountdownCardState();
}

class _CountdownCardState extends ConsumerState<CountdownCard> {
  Timer? _timer;
  Duration _remainingTime = Duration.zero;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startTimer() {
    _updateRemainingTime();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (mounted) {
        setState(() {
          _updateRemainingTime();
        });
      }
    });
  }

  void _updateRemainingTime() {
    final nextPrayer = ref.read(nextPrayerProvider);
    if (nextPrayer != null) {
      final now = DateTime.now();
      _remainingTime = nextPrayer.difference(now);
      if (_remainingTime.isNegative) {
        _remainingTime = Duration.zero;
      }
    }
  }

  double _calculateProgress() {
    final nextPrayer = ref.read(nextPrayerProvider);
    if (nextPrayer == null) return 0.0;

    final now = DateTime.now();
    final prayers = [
      widget.prayerTimes.fajr,
      widget.prayerTimes.dhuhr,
      widget.prayerTimes.asr,
      widget.prayerTimes.maghrib,
      widget.prayerTimes.isha,
    ];

    DateTime? previousPrayer;
    for (final prayer in prayers) {
      if (prayer.isAfter(now)) {
        break;
      }
      previousPrayer = prayer;
    }

    previousPrayer ??= widget.prayerTimes.isha.subtract(const Duration(days: 1));

    final totalDuration = nextPrayer.difference(previousPrayer);
    final elapsed = now.difference(previousPrayer);

    if (totalDuration.inSeconds == 0) return 0.0;

    return (elapsed.inSeconds / totalDuration.inSeconds).clamp(0.0, 1.0);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final nextPrayerName = ref.watch(nextPrayerNameProvider);
    final nextPrayer = ref.watch(nextPrayerProvider);
    final progress = _calculateProgress();

    if (nextPrayer == null) {
      return const SizedBox.shrink();
    }

    final timeFormat = DateFormat('HH:mm');
    final l10n = AppLocalizations.of(context);

    return IslamicCard(
      showBorder: true,
      elevation: 2,
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          Text(
            l10n.nextPrayer,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            nextPrayerName,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: theme.colorScheme.primary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            timeFormat.format(nextPrayer),
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 24),
          Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                width: 140,
                height: 140,
                child: CircularProgressIndicator(
                  value: progress,
                  strokeWidth: 10,
                  strokeCap: StrokeCap.round,
                  backgroundColor: theme.colorScheme.surfaceContainerHighest,
                  color: theme.colorScheme.primary,
                ),
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    formatCountdown(_remainingTime),
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      fontFeatures: [const FontFeature.tabularFigures()],
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    l10n.remaining,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
