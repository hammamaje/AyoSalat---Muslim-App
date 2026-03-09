import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/providers/location_provider.dart';
import '../../../../core/providers/prayer_provider.dart';
import '../../../../core/providers/weather_provider.dart';
import '../../../../data/models/location_point.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../shared/widgets/islamic_card.dart';

class HeaderCard extends ConsumerWidget {
  const HeaderCard({
    super.key,
    required this.gregorianDate,
    required this.hijriDate,
    required this.city,
  });

  final String gregorianDate;
  final String hijriDate;
  final String city;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final weatherAsync = ref.watch(currentWeatherProvider);

    return IslamicCard(
      patternOpacity: 0.03,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.location_on,
                color: theme.colorScheme.primary,
                size: 18,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  city,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: theme.colorScheme.primary,
                  ),
                ),
              ),
              // Weather display
              weatherAsync.when(
                data: (weather) => Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primaryContainer
                        .withValues(alpha: 0.5),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(weather.icon, style: const TextStyle(fontSize: 16)),
                      const SizedBox(width: 4),
                      Text(
                        '${weather.temperature.round()}°C',
                        style: theme.textTheme.labelMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                loading: () => const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
                error: (e, st) => const SizedBox.shrink(),
              ),
              const SizedBox(width: 4),
              IconButton(
                icon: const Icon(Icons.edit_location_alt, size: 18),
                onPressed: () => _showLocationPicker(context, ref),
                tooltip: AppLocalizations.of(context).changeLocation,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(
                  minWidth: 32,
                  minHeight: 32,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            gregorianDate,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w500,
            ),
          ),
          if (hijriDate.isNotEmpty) ...[
            const SizedBox(height: 2),
            Text(
              hijriDate,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
              ),
            ),
          ],
        ],
      ),
    );
  }

  void _showLocationPicker(BuildContext context, WidgetRef ref) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => _LocationPickerSheet(ref: ref),
    );
  }
}

// ---------------------------------------------------------------------------

class _LocationPickerSheet extends StatefulWidget {
  const _LocationPickerSheet({required this.ref});

  final WidgetRef ref;

  @override
  State<_LocationPickerSheet> createState() => _LocationPickerSheetState();
}

class _LocationPickerSheetState extends State<_LocationPickerSheet> {
  final _searchController = TextEditingController();
  List<LocationPoint> _results = [];
  bool _isSearching = false;
  bool _isDetecting = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _searchCities(String query) async {
    if (query.trim().isEmpty) {
      setState(() => _results = []);
      return;
    }
    setState(() => _isSearching = true);
    final service = widget.ref.read(locationServiceProvider);
    final results = await service.searchCities(query);
    if (mounted) {
      setState(() {
        _results = results;
        _isSearching = false;
      });
    }
  }

  Future<void> _useGpsLocation() async {
    setState(() => _isDetecting = true);
    // Clear any manual override so the GPS path is used
    widget.ref.read(manualLocationProvider.notifier).state = null;
    widget.ref.invalidate(currentLocationProvider);
    widget.ref.invalidate(todayPrayerTimesProvider);
    if (mounted) {
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context).detectingLocation)),
      );
    }
  }

  void _selectCity(LocationPoint location) {
    widget.ref.read(manualLocationProvider.notifier).state = location;
    widget.ref.invalidate(currentLocationProvider);
    widget.ref.invalidate(todayPrayerTimesProvider);
    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          AppLocalizations.of(context).locationChangedTo(location.city),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);

    return Padding(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 16,
        bottom: MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Drag handle
          Center(
            child: Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                color: theme.colorScheme.onSurface.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          Text(
            l10n.changeLocation,
            style: theme.textTheme.titleLarge
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          // GPS button
          FilledButton.icon(
            onPressed: _isDetecting ? null : _useGpsLocation,
            icon: _isDetecting
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.my_location),
            label: Text(
              _isDetecting ? l10n.detecting : l10n.useGpsLocation,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              const Expanded(child: Divider()),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Text(
                  l10n.orSearchCity,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                  ),
                ),
              ),
              const Expanded(child: Divider()),
            ],
          ),
          const SizedBox(height: 12),
          // Search field
          TextField(
            controller: _searchController,
            decoration: InputDecoration(
              hintText: l10n.searchCityHint,
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              suffixIcon: _isSearching
                  ? const Padding(
                      padding: EdgeInsets.all(12),
                      child: SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                    )
                  : null,
            ),
            textInputAction: TextInputAction.search,
            onChanged: _searchCities,
          ),
          const SizedBox(height: 8),
          // Results
          if (_results.isNotEmpty)
            ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 240),
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: _results.length,
                itemBuilder: (context, index) {
                  final loc = _results[index];
                  return ListTile(
                    leading: const Icon(Icons.location_on_outlined),
                    title: Text(loc.city),
                    subtitle: Text(
                      '${loc.latitude.toStringAsFixed(4)}, '
                      '${loc.longitude.toStringAsFixed(4)}',
                    ),
                    onTap: () => _selectCity(loc),
                  );
                },
              ),
            )
          else if (_searchController.text.isNotEmpty && !_isSearching)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: Center(
                child: Text(
                  l10n.cityNotFound,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color:
                        theme.colorScheme.onSurface.withValues(alpha: 0.5),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
