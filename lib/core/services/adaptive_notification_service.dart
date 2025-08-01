import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;

class AdaptiveNotificationService {
  static final AdaptiveNotificationService _instance = AdaptiveNotificationService._internal();
  factory AdaptiveNotificationService() => _instance;
  AdaptiveNotificationService._internal();

  FlutterLocalNotificationsPlugin? _notificationsPlugin;
  bool _isInitialized = false;

  Future<void> initialize() async {
    // Skip notifications on Windows desktop completely
    if (kIsWeb || Platform.isWindows) {
      debugPrint('Notifications disabled for Windows desktop');
      return;
    }

    try {
      _notificationsPlugin = FlutterLocalNotificationsPlugin();
      
      const AndroidInitializationSettings initializationSettingsAndroid =
          AndroidInitializationSettings('@mipmap/ic_launcher');
      
      const DarwinInitializationSettings initializationSettingsIOS =
          DarwinInitializationSettings(
        requestAlertPermission: true,
        requestBadgePermission: true,
        requestSoundPermission: true,
      );

      const InitializationSettings initializationSettings = InitializationSettings(
        android: initializationSettingsAndroid,
        iOS: initializationSettingsIOS,
      );

      await _notificationsPlugin!.initialize(
        initializationSettings,
        onDidReceiveNotificationResponse: _onNotificationTapped,
      );

      _isInitialized = true;
    } catch (e) {
      debugPrint('Failed to initialize notifications: $e');
    }
  }

  Future<void> requestPermissions() async {
    if (!_isInitialized || _notificationsPlugin == null) return;

    try {
      await _notificationsPlugin!.resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>()?.requestNotificationsPermission();
      
      await _notificationsPlugin!.resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin>()?.requestPermissions(
        alert: true,
        badge: true,
        sound: true,
      );
    } catch (e) {
      debugPrint('Failed to request notification permissions: $e');
    }
  }

  Future<void> showNotification({
    required int id,
    required String title,
    required String body,
    String? payload,
  }) async {
    if (!_isInitialized || _notificationsPlugin == null) {
      debugPrint('Notifications not available - showing in-app notification');
      return;
    }

    try {
      const AndroidNotificationDetails androidPlatformChannelSpecifics =
          AndroidNotificationDetails(
        'carvita_maintenance',
        'Maintenance Reminders',
        channelDescription: 'Notifications for vehicle maintenance reminders',
        importance: Importance.high,
        priority: Priority.high,
        showWhen: true,
      );

      const DarwinNotificationDetails iOSPlatformChannelSpecifics =
          DarwinNotificationDetails(
        presentAlert: true,
        presentBadge: true,
        presentSound: true,
      );

      const NotificationDetails platformChannelSpecifics = NotificationDetails(
        android: androidPlatformChannelSpecifics,
        iOS: iOSPlatformChannelSpecifics,
      );

      await _notificationsPlugin!.show(
        id,
        title,
        body,
        platformChannelSpecifics,
        payload: payload,
      );
    } catch (e) {
      debugPrint('Failed to show notification: $e');
    }
  }

  Future<void> cancelNotification(int id) async {
    if (!_isInitialized || _notificationsPlugin == null) return;

    try {
      await _notificationsPlugin!.cancel(id);
    } catch (e) {
      debugPrint('Failed to cancel notification: $e');
    }
  }

  Future<void> cancelAllNotifications() async {
    if (!_isInitialized || _notificationsPlugin == null) return;

    try {
      await _notificationsPlugin!.cancelAll();
    } catch (e) {
      debugPrint('Failed to cancel all notifications: $e');
    }
  }

  void _onNotificationTapped(NotificationResponse response) {
    // Handle notification tap
    debugPrint('Notification tapped: ${response.payload}');
  }

  bool get isAvailable => _isInitialized && _notificationsPlugin != null;

  Future<void> scheduleNotification({
    required int id,
    required String title,
    required String body,
    required DateTime scheduledDateTime,
    String? payload,
  }) async {
    if (!_isInitialized || _notificationsPlugin == null) {
      debugPrint('Notifications not available - skipping scheduled notification');
      return;
    }

    // ensure scheduledDateTime is in the future
    if (scheduledDateTime.isBefore(DateTime.now())) {
      return;
    }

    try {
      final tz.TZDateTime tzScheduledDate = tz.TZDateTime.from(
        scheduledDateTime,
        tz.local,
      );
      
      await _notificationsPlugin!.zonedSchedule(
        id,
        title,
        body,
        tzScheduledDate,
        const NotificationDetails(
          android: AndroidNotificationDetails(
            'carvita_channel_id',
            'CarVita Reminders',
            channelDescription: 'Channel for CarVita maintenance reminders.',
            importance: Importance.max,
            priority: Priority.high,
            icon: '@mipmap/ic_launcher',
          ),
          iOS: DarwinNotificationDetails(
            presentAlert: true,
            presentBadge: true,
            presentSound: true,
          ),
        ),
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        payload: payload,
        matchDateTimeComponents: DateTimeComponents.dateAndTime,
      );
    } catch (e) {
      debugPrint('Failed to schedule notification: $e');
    }
  }

  Future<void> checkPendingNotifications() async {
    if (!_isInitialized || _notificationsPlugin == null) {
      debugPrint('Notifications not available - skipping pending check');
      return;
    }

    try {
      final List<PendingNotificationRequest> pendingNotificationRequests =
          await _notificationsPlugin!.pendingNotificationRequests();
      debugPrint('Pending notifications: ${pendingNotificationRequests.length}');
    } catch (e) {
      debugPrint('Failed to check pending notifications: $e');
    }
  }
} 