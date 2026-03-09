import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hijri/hijri_calendar.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:share_plus/share_plus.dart';

import '../../../core/providers/location_provider.dart';
import '../../../core/providers/schedule_provider.dart';
import '../../../core/utils/page_transitions.dart';
import '../../../data/models/prayer_time.dart';
import '../../../l10n/app_localizations.dart';

class ScheduleScreen extends ConsumerWidget {
  const ScheduleScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final query = ref.watch(scheduleQueryProvider);
    final scheduleAsync = ref.watch(schedulePrayerTimesProvider(query));
    final scheduleData = scheduleAsync.asData?.value;
    final settings = ref.watch(settingsProvider);
    final locationAsync = ref.watch(currentLocationProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context).scheduleTitle),
        actions: [
          IconButton(
            onPressed: scheduleData == null || scheduleData.isEmpty
                ? null
                : () async {
                    final l10n = AppLocalizations.of(context);
                    final locale = Localizations.localeOf(context).languageCode;
                    final localeStr = locale == 'en' ? 'en_US' : 'id_ID';
                    final labels = _ScheduleLabels(
                      header: switch (query.range) {
                        ScheduleRange.daily => l10n.scheduleDailyTitle,
                        ScheduleRange.weekly => l10n.scheduleWeeklyTitle,
                        ScheduleRange.monthly => l10n.scheduleMonthlyTitle,
                        ScheduleRange.ramadan => l10n.scheduleRamadanFullTitle,
                      },
                      methodLabel: l10n.scheduleMethodLabel(settings.calculationMethod, settings.madhab),
                      prayerNames: [l10n.imsak, l10n.fajr, l10n.dhuhr, l10n.asr, l10n.maghrib, l10n.isha],
                      sharedFrom: l10n.sharedFrom,
                      dateColumnHeader: l10n.date,
                      locale: localeStr,
                    );
                    try {
                      final pdfPath = await _exportPdfFile(
                        query: query,
                        items: scheduleData,
                        city: settings.city,
                        labels: labels,
                      );

                      await SharePlus.instance.share(
                        ShareParams(
                          text: l10n.schedulePdfShareText,
                          subject: l10n.schedulePdfShareSubject,
                          files: [XFile(pdfPath)],
                        ),
                      );
                    } catch (_) {
                      // Fallback to text share.
                      await SharePlus.instance.share(
                        ShareParams(
                          text: _buildShareText(
                            query: query,
                            items: scheduleData,
                            city: settings.city,
                            labels: labels,
                            andMoreDays: (count) => l10n.andMoreDays(count),
                          ),
                          subject: l10n.scheduleShareSubject,
                        ),
                      );
                    }
                  },
            icon: const Icon(Icons.picture_as_pdf_outlined),
            tooltip: AppLocalizations.of(context).exportPdf,
          ),
          IconButton(
            onPressed: scheduleData == null || scheduleData.isEmpty
                ? null
                : () async {
                    final l10n = AppLocalizations.of(context);
                    final locale = Localizations.localeOf(context).languageCode;
                    final localeStr = locale == 'en' ? 'en_US' : 'id_ID';
                    final labels = _ScheduleLabels(
                      header: switch (query.range) {
                        ScheduleRange.daily => l10n.scheduleDailyTitle,
                        ScheduleRange.weekly => l10n.scheduleWeeklyTitle,
                        ScheduleRange.monthly => l10n.scheduleMonthlyTitle,
                        ScheduleRange.ramadan => l10n.scheduleRamadanFullTitle,
                      },
                      methodLabel: l10n.scheduleMethodLabel(settings.calculationMethod, settings.madhab),
                      prayerNames: [l10n.imsak, l10n.fajr, l10n.dhuhr, l10n.asr, l10n.maghrib, l10n.isha],
                      sharedFrom: l10n.sharedFrom,
                      dateColumnHeader: l10n.date,
                      locale: localeStr,
                    );
                    await SharePlus.instance.share(
                      ShareParams(
                        text: _buildShareText(
                          query: query,
                          items: scheduleData,
                          city: settings.city,
                          labels: labels,
                          andMoreDays: (count) => l10n.andMoreDays(count),
                        ),
                        subject: l10n.scheduleShareSubject,
                      ),
                    );
                  },
            icon: const Icon(Icons.share_outlined),
            tooltip: AppLocalizations.of(context).shareSchedule,
          ),
          IconButton(
            onPressed: () {
              final current = ref.read(scheduleQueryProvider);
              ref.read(scheduleQueryProvider.notifier).state = current.copyWith(
                    focusDate: DateTime.now(),
                  );
            },
            icon: const Icon(Icons.today),
            tooltip: AppLocalizations.of(context).backToToday,
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: _RangeSelector(
              currentRange: query.range,
              onChanged: (range) {
                ref.read(scheduleQueryProvider.notifier).state = query.copyWith(
                      range: range,
                    );
              },
            ),
          ),
          _DateNavigator(
            range: query.range,
            focusDate: query.focusDate,
            onPrevious: () {
              ref.read(scheduleQueryProvider.notifier).state = query.copyWith(
                    focusDate: _moveDate(query.focusDate, query.range, -1),
                  );
            },
            onNext: () {
              ref.read(scheduleQueryProvider.notifier).state = query.copyWith(
                    focusDate: _moveDate(query.focusDate, query.range, 1),
                  );
            },
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    const Icon(Icons.place_outlined),
                    const SizedBox(width: 8),
                    Expanded(
                      child: locationAsync.when(
                        data: (location) => Text(
                          '${location.city} • ${settings.calculationMethod} • ${settings.madhab}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        loading: () => Text(AppLocalizations.of(context).scheduleLoadingLocation),
                        error: (err, _) => Text(
                          '${settings.city} • ${settings.calculationMethod} • ${settings.madhab}',
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: scheduleAsync.when(
              data: (items) {
                if (query.range == ScheduleRange.ramadan) {
                  return _RamadanTable(prayerTimes: items);
                }

                return _ScheduleList(
                  prayerTimes: items,
                  showHijriEvents: query.range == ScheduleRange.monthly,
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, stack) => Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Text(
                    '${AppLocalizations.of(context).scheduleLoadError}: $error',
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Helper class to pass localized labels to share/export functions.
class _ScheduleLabels {
  final String header;
  final String methodLabel;
  final List<String> prayerNames; // [imsak, fajr, dhuhr, asr, maghrib, isha]
  final String sharedFrom;
  final String dateColumnHeader;
  final String locale;

  const _ScheduleLabels({
    required this.header,
    required this.methodLabel,
    required this.prayerNames,
    required this.sharedFrom,
    required this.dateColumnHeader,
    required this.locale,
  });
}

String _buildShareText({
  required ScheduleQuery query,
  required List<PrayerTime> items,
  required String city,
  required _ScheduleLabels labels,
  required String Function(int) andMoreDays,
}) {
  final dateFormat = DateFormat('d MMM y', labels.locale);
  final timeFormat = DateFormat('HH:mm');
  final pn = labels.prayerNames;

  final lines = <String>[
    '${labels.header} - $city',
    labels.methodLabel,
    '',
  ];

  for (final item in items.take(10)) {
    lines.add(
      '${dateFormat.format(item.date)} | '
      '${pn[0]} ${timeFormat.format(item.imsak)} '
      '${pn[1]} ${timeFormat.format(item.fajr)} '
      '${pn[2]} ${timeFormat.format(item.dhuhr)} '
      '${pn[3]} ${timeFormat.format(item.asr)} '
      '${pn[4]} ${timeFormat.format(item.maghrib)} '
      '${pn[5]} ${timeFormat.format(item.isha)}',
    );
  }

  if (items.length > 10) {
    lines.add(andMoreDays(items.length - 10));
  }

  lines.add('');
  lines.add(labels.sharedFrom);
  return lines.join('\n');
}

Future<String> _exportPdfFile({
  required ScheduleQuery query,
  required List<PrayerTime> items,
  required String city,
  required _ScheduleLabels labels,
}) async {
  final pdf = pw.Document();
  final timeFormat = DateFormat('HH:mm');
  final dateFormat = DateFormat('d MMM y', labels.locale);
  final pn = labels.prayerNames;

  pdf.addPage(
    pw.MultiPage(
      build: (context) => [
        pw.Text(
          '${labels.header} - $city',
          style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 16),
        ),
        pw.SizedBox(height: 6),
        pw.Text(labels.methodLabel),
        pw.SizedBox(height: 12),
        pw.TableHelper.fromTextArray(
          headers: [labels.dateColumnHeader, pn[0], pn[1], pn[2], pn[3], pn[4], pn[5]],
          data: items
              .map(
                (e) => [
                  dateFormat.format(e.date),
                  timeFormat.format(e.imsak),
                  timeFormat.format(e.fajr),
                  timeFormat.format(e.dhuhr),
                  timeFormat.format(e.asr),
                  timeFormat.format(e.maghrib),
                  timeFormat.format(e.isha),
                ],
              )
              .toList(),
        ),
      ],
    ),
  );

  final tempDir = await getTemporaryDirectory();
  final filename = 'ayosalat_${query.range.name}_${DateTime.now().millisecondsSinceEpoch}.pdf';
  final file = File('${tempDir.path}/$filename');
  await file.writeAsBytes(await pdf.save());
  return file.path;
}

DateTime _moveDate(DateTime date, ScheduleRange range, int step) {
  switch (range) {
    case ScheduleRange.daily:
      return date.add(Duration(days: step));
    case ScheduleRange.weekly:
      return date.add(Duration(days: 7 * step));
    case ScheduleRange.monthly:
      return DateTime(date.year, date.month + step, 1);
    case ScheduleRange.ramadan:
      return DateTime(date.year + step, date.month, date.day);
  }
}

class _RangeSelector extends StatelessWidget {
  const _RangeSelector({
    required this.currentRange,
    required this.onChanged,
  });

  final ScheduleRange currentRange;
  final ValueChanged<ScheduleRange> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return SegmentedButton<ScheduleRange>(
      segments: [
        ButtonSegment(
          value: ScheduleRange.daily,
          label: _SegmentLabel(text: l10n.scheduleDaily),
        ),
        ButtonSegment(
          value: ScheduleRange.weekly,
          label: _SegmentLabel(text: l10n.scheduleWeekly),
        ),
        ButtonSegment(
          value: ScheduleRange.monthly,
          label: _SegmentLabel(text: l10n.scheduleMonthly),
        ),
        ButtonSegment(
          value: ScheduleRange.ramadan,
          label: _SegmentLabel(text: l10n.scheduleRamadan),
        ),
      ],
      selected: {currentRange},
      onSelectionChanged: (selection) => onChanged(selection.first),
      showSelectedIcon: false,
    );
  }
}

class _SegmentLabel extends StatelessWidget {
  const _SegmentLabel({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 72,
      child: Text(
        text,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.labelMedium,
      ),
    );
  }
}

class _DateNavigator extends StatelessWidget {
  const _DateNavigator({
    required this.range,
    required this.focusDate,
    required this.onPrevious,
    required this.onNext,
  });

  final ScheduleRange range;
  final DateTime focusDate;
  final VoidCallback onPrevious;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).languageCode;
    final localeStr = locale == 'en' ? 'en_US' : 'id_ID';
    final title = _getTitle(localeStr, context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Row(
        children: [
          IconButton(onPressed: onPrevious, icon: const Icon(Icons.chevron_left)),
          Expanded(
            child: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
          IconButton(onPressed: onNext, icon: const Icon(Icons.chevron_right)),
        ],
      ),
    );
  }

  String _getTitle(String localeStr, BuildContext context) {
    final day = DateFormat('EEEE, d MMMM y', localeStr).format(focusDate);
    final month = DateFormat('MMMM y', localeStr).format(focusDate);

    switch (range) {
      case ScheduleRange.daily:
        return day;
      case ScheduleRange.weekly:
        final start = focusDate.subtract(Duration(days: focusDate.weekday - 1));
        final end = start.add(const Duration(days: 6));
        return '${DateFormat('d MMM', localeStr).format(start)} - ${DateFormat('d MMM y', localeStr).format(end)}';
      case ScheduleRange.monthly:
        return month;
      case ScheduleRange.ramadan:
        final hYear = HijriCalendar.fromDate(focusDate).hYear;
        return AppLocalizations.of(context).scheduleRamadanYear(hYear);
    }
  }
}

class _ScheduleList extends ConsumerWidget {
  const _ScheduleList({
    required this.prayerTimes,
    required this.showHijriEvents,
  });

  final List<PrayerTime> prayerTimes;
  final bool showHijriEvents;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final events = ref.watch(hijriEventsProvider);
    final locale = Localizations.localeOf(context).languageCode;
    final localeStr = locale == 'en' ? 'en_US' : 'id_ID';

    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      itemCount: prayerTimes.length,
      separatorBuilder: (_, index) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        final item = prayerTimes[index];
        final hijri = HijriCalendar.fromDate(item.date);
        final event = events['${hijri.hMonth}-${hijri.hDay}'];

        return StaggeredEntrance(
          index: index,
          child: Card(
            child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  DateFormat('EEEE, d MMMM y', localeStr).format(item.date),
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                const SizedBox(height: 2),
                Text(
                  '${hijri.hDay} ${hijri.getLongMonthName()} ${hijri.hYear} H',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                if (showHijriEvents && event != null) ...[
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.primaryContainer,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.event,
                          size: 14,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          event,
                          style: Theme.of(context).textTheme.labelMedium,
                        ),
                      ],
                    ),
                  ),
                ],
                const SizedBox(height: 10),
                _PrayerRow(prayerTime: item),
              ],
            ),
          ),
        ),
        );
      },
    );
  }
}

class _PrayerRow extends StatelessWidget {
  const _PrayerRow({required this.prayerTime});

  final PrayerTime prayerTime;

  @override
  Widget build(BuildContext context) {
    final f = DateFormat('HH:mm');
    final l10n = AppLocalizations.of(context);
    final items = [
      (l10n.imsak, prayerTime.imsak),
      (l10n.fajr, prayerTime.fajr),
      (l10n.dhuhr, prayerTime.dhuhr),
      (l10n.asr, prayerTime.asr),
      (l10n.maghrib, prayerTime.maghrib),
      (l10n.isha, prayerTime.isha),
    ];

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: items
          .map(
            (item) => Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                '${item.$1} ${f.format(item.$2)}',
                style: Theme.of(context).textTheme.labelMedium,
              ),
            ),
          )
          .toList(),
    );
  }
}

class _RamadanTable extends StatelessWidget {
  const _RamadanTable({required this.prayerTimes});

  final List<PrayerTime> prayerTimes;

  @override
  Widget build(BuildContext context) {
    final f = DateFormat('HH:mm');
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final localeStr = locale == 'en' ? 'en_US' : 'id_ID';

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(12, 0, 12, 16),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          columns: [
            DataColumn(label: Text(l10n.day)),
            DataColumn(label: Text(l10n.date)),
            DataColumn(label: Text(l10n.imsak)),
            DataColumn(label: Text(l10n.fajr)),
            DataColumn(label: Text(l10n.breakFast)),
          ],
          rows: prayerTimes.asMap().entries.map((entry) {
            final day = entry.key + 1;
            final pt = entry.value;
            return DataRow(
              cells: [
                DataCell(Text(day.toString())),
                DataCell(Text(DateFormat('d MMM', localeStr).format(pt.date))),
                DataCell(Text(f.format(pt.imsak))),
                DataCell(Text(f.format(pt.fajr))),
                DataCell(Text(f.format(pt.maghrib))),
              ],
            );
          }).toList(),
        ),
      ),
    );
  }
}
