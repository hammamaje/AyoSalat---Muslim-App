import 'dart:async';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/countdown_formatter.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../shared/widgets/islamic_card.dart';

class RamadanBanner extends StatefulWidget {
  const RamadanBanner({
    super.key,
    required this.imsakTime,
    required this.iftarTime,
  });

  final DateTime imsakTime;
  final DateTime iftarTime;

  @override
  State<RamadanBanner> createState() => _RamadanBannerState();
}

class _RamadanBannerState extends State<RamadanBanner> {
  Timer? _timer;
  Duration _remainingTime = Duration.zero;
  bool _isCountingToIftar = true;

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
    _updateCountdown();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (mounted) {
        setState(_updateCountdown);
      }
    });
  }

  void _updateCountdown() {
    final now = DateTime.now();
    
    if (now.isBefore(widget.imsakTime)) {
      // Before Imsak - countdown to Imsak
      _isCountingToIftar = false;
      _remainingTime = widget.imsakTime.difference(now);
    } else if (now.isBefore(widget.iftarTime)) {
      // After Imsak, before Maghrib - countdown to Iftar
      _isCountingToIftar = true;
      _remainingTime = widget.iftarTime.difference(now);
    } else {
      // After Maghrib - countdown to tomorrow's Imsak
      _isCountingToIftar = false;
      final tomorrowImsak = widget.imsakTime.add(const Duration(days: 1));
      _remainingTime = tomorrowImsak.difference(now);
    }

    if (_remainingTime.isNegative) {
      _remainingTime = Duration.zero;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final timeFormat = DateFormat('HH:mm');
    final l10n = AppLocalizations.of(context);

    return IslamicCard(
      gradient: const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          AppColors.ramadanPrimary,
          Color(0xFF8B5FC7),
        ],
      ),
      patternOpacity: 0.06,
      showBorder: true,
      borderColor: AppColors.ramadanGold.withValues(alpha: 0.4),
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.nightlight_round,
                color: Colors.white,
                size: 24,
              ),
              const SizedBox(width: 8),
              Text(
                l10n.ramadanMode,
                style: theme.textTheme.titleMedium?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _TimeInfo(
                label: l10n.imsak,
                time: timeFormat.format(widget.imsakTime),
              ),
              Container(
                width: 1,
                height: 40,
                color: Colors.white.withValues(alpha: 0.3),
              ),
              _TimeInfo(
                label: l10n.iftar,
                time: timeFormat.format(widget.iftarTime),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  _isCountingToIftar ? Icons.restaurant : Icons.free_breakfast,
                  color: Colors.white,
                  size: 20,
                ),
                const SizedBox(width: 8),
                Text(
                  _isCountingToIftar ? l10n.countdownToIftar : l10n.countdownToImsak,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: Colors.white.withValues(alpha: 0.9),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  formatCountdown(_remainingTime),
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontFeatures: [const FontFeature.tabularFigures()],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TimeInfo extends StatelessWidget {
  const _TimeInfo({
    required this.label,
    required this.time,
  });

  final String label;
  final String time;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      children: [
        Text(
          label,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: Colors.white.withValues(alpha: 0.8),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          time,
          style: theme.textTheme.headlineSmall?.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontFeatures: [const FontFeature.tabularFigures()],
          ),
        ),
      ],
    );
  }
}
