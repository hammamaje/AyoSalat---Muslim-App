import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

import 'app/app.dart';
import 'core/providers/location_provider.dart';
import 'core/providers/notification_provider.dart';
import 'data/services/workmanager_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Indonesian locale
  await initializeDateFormatting('id_ID', null);

  // Initialize Hive for local storage (favorites, cached data)
  await Hive.initFlutter();

  // Initialize timezone database and set device local timezone.
  tz.initializeTimeZones();
  try {
    final String localTimezoneName = await FlutterTimezone.getLocalTimezone();
    tz.setLocalLocation(tz.getLocation(localTimezoneName));
  } catch (_) {
    try {
      tz.setLocalLocation(tz.getLocation('Asia/Jakarta'));
    } catch (_) {}
  }

  // Initialize WorkManager for background notification scheduling.
  try {
    await initializeWorkManager();
  } catch (_) {}

  // Create provider container and restore persisted settings.
  final container = ProviderContainer();

  // Restore settings from SharedPreferences so they survive restart.
  try {
    final saved = await SettingsPersistence.loadSettings();
    container.read(settingsProvider.notifier).state = saved;
  } catch (_) {}

  // Initialize notification service.
  try {
    await container.read(notificationServiceProvider).initialize();
  } catch (_) {}

  runApp(
    UncontrolledProviderScope(
      container: container,
      child: const AyoSalatApp(),
    ),
  );
}
