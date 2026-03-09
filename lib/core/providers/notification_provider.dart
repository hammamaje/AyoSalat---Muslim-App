import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/services/notification_service.dart';

final notificationServiceProvider = Provider((ref) {
  return NotificationService();
});

final notificationPermissionProvider = FutureProvider<bool>((ref) async {
  final service = ref.watch(notificationServiceProvider);
  await service.initialize();
  return await service.requestPermissions();
});
