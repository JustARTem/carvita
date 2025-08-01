import 'package:flutter/foundation.dart';

class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  Future<void> initialize() async {
    debugPrint('Stub notification service initialized (notifications disabled)');
  }

  Future<void> requestPermissions() async {
    debugPrint('Stub notification service - permissions request ignored');
  }

  Future<bool> checkPermissions() async {
    debugPrint('Stub notification service - check permissions ignored');
    return false;
  }

  Future<void> showNotification({
    required int id,
    required String title,
    required String body,
    String? payload,
  }) async {
    debugPrint('Stub notification service - notification ignored: $title - $body');
  }

  Future<void> scheduleNotification({
    required int id,
    required String title,
    required String body,
    required DateTime scheduledDateTime,
    String? payload,
  }) async {
    debugPrint('Stub notification service - scheduled notification ignored: $title - $body');
  }

  Future<void> cancelNotification(int id) async {
    debugPrint('Stub notification service - cancel notification ignored: $id');
  }

  Future<void> cancelAllNotifications() async {
    debugPrint('Stub notification service - cancel all notifications ignored');
  }

  Future<void> checkPendingNotifications() async {
    debugPrint('Stub notification service - check pending notifications ignored');
  }

  bool get isAvailable => false;
}
