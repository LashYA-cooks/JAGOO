import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:android_alarm_manager_plus/android_alarm_manager_plus.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tz;
import '../models/alarm_model.dart';

final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
FlutterLocalNotificationsPlugin();

class AlarmService {
  static Future<void> initialize() async {
    tz.initializeTimeZones();

    const AndroidInitializationSettings androidSettings =
    AndroidInitializationSettings('@mipmap/ic_launcher');

    const InitializationSettings initSettings =
    InitializationSettings(android: androidSettings);

    await flutterLocalNotificationsPlugin.initialize(initSettings);
    await AndroidAlarmManager.initialize();
  }

  static Future<void> scheduleAlarm(AlarmModel alarm) async {
    final timeParts = alarm.time.split(':');
    final hour = int.parse(timeParts[0]);
    final minute = int.parse(timeParts[1]);

    final now = DateTime.now();
    var alarmTime = DateTime(now.year, now.month, now.day, hour, minute);

    if (alarmTime.isBefore(now)) {
      alarmTime = alarmTime.add(const Duration(days: 1));
    }

    await AndroidAlarmManager.oneShotAt(
      alarmTime,
      alarm.id.hashCode,
      fireAlarm,
      exact: true,
      wakeup: true,
      rescheduleOnReboot: true,
      params: {
        'quote': alarm.quote,
        'music': alarm.music,
        'id': alarm.id,
      },
    );
  }

  static Future<void> cancelAlarm(String id) async {
    await AndroidAlarmManager.cancel(id.hashCode);
  }

  @pragma('vm:entry-point')
  static Future<void> fireAlarm(int id, Map<String, dynamic> params) async {
    const AndroidNotificationDetails androidDetails =
    AndroidNotificationDetails(
      'alarm_channel',
      'Alarms',
      channelDescription: 'JAGOO Alarm Notifications',
      importance: Importance.max,
      priority: Priority.high,
      fullScreenIntent: true,
      category: AndroidNotificationCategory.alarm,
    );

    const NotificationDetails notificationDetails =
    NotificationDetails(android: androidDetails);

    await flutterLocalNotificationsPlugin.show(
      id,
      '⏰ JAGOO — Wake Up!',
      params['quote'] ?? 'Rise and shine!',
      notificationDetails,
    );
  }
}