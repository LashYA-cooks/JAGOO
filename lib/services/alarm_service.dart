import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:android_alarm_manager_plus/android_alarm_manager_plus.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tz;
import 'package:flutter_tts/flutter_tts.dart';
import '../models/alarm_model.dart';
import '../main.dart';
import '../screens/alarm/alarm_ring_screen.dart';

final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();

@pragma('vm:entry-point')
Future<void> fireAlarmTopLevel(int id, Map<String, dynamic> params) async {
  debugPrint('JAGOO BACKGROUND: Alarm Fired for ID $id');

  // 1. START THE VOICE ALARM IMMEDIATELY (MOST IMPORTANT)
  try {
    FlutterTts tts = FlutterTts();
    await tts.setLanguage("en-US");
    await tts.setSpeechRate(0.4);
    await tts.setVolume(1.0);
    // Repeat the wake up call a few times
    String quote = params['quote'] ?? "Rise and shine!";
    await tts.speak("Wake up! Wake up! It is time to start your day. $quote");
    debugPrint('JAGOO BACKGROUND: TTS Started');
  } catch (e) {
    debugPrint('JAGOO BACKGROUND: TTS Error: $e');
  }

  // 2. SHOW THE NOTIFICATION (UI FEEDBACK)
  try {
    // Try both naming conventions for the icon
    String iconName = 'ic_launcher';
    
    const AndroidInitializationSettings androidSettings =
        AndroidInitializationSettings('ic_launcher');
    const InitializationSettings initSettings =
        InitializationSettings(android: androidSettings);
    
    await flutterLocalNotificationsPlugin.initialize(initSettings);

    const AndroidNotificationDetails androidDetails = AndroidNotificationDetails(
      'jagoo_alarm_channel_v4',
      'JAGOO Alarms',
      channelDescription: 'Emergency wake-up alarms',
      importance: Importance.max,
      priority: Priority.high,
      fullScreenIntent: true,
      ongoing: true,
      autoCancel: false,
      audioAttributesUsage: AudioAttributesUsage.alarm,
      category: AndroidNotificationCategory.alarm,
      visibility: NotificationVisibility.public,
    );

    const NotificationDetails notificationDetails =
        NotificationDetails(android: androidDetails);

    await flutterLocalNotificationsPlugin.show(
      id,
      '⏰ JAGOO — Wake Up!',
      params['quote'] ?? 'Rise and shine!',
      notificationDetails,
      payload: params['id'],
    );
    debugPrint('JAGOO BACKGROUND: Notification Shown');
  } catch (e) {
    debugPrint('JAGOO BACKGROUND: Notification Error: $e');
    // If ic_launcher fails, try one more time with a default android resource
    try {
        const AndroidInitializationSettings androidSettings =
            AndroidInitializationSettings('@mipmap/ic_launcher');
        await flutterLocalNotificationsPlugin.initialize(const InitializationSettings(android: androidSettings));
        await flutterLocalNotificationsPlugin.show(id, '⏰ JAGOO — Wake Up!', params['quote'] ?? 'Rise and shine!', const NotificationDetails(android: AndroidNotificationDetails('jagoo_alarm_channel_v4', 'JAGOO Alarms')), payload: params['id']);
    } catch (e2) {
        debugPrint('JAGOO BACKGROUND: Final Notification Attempt Failed: $e2');
    }
  }
}

class AlarmService {
  static Future<void> initialize() async {
    tz.initializeTimeZones();

    const AndroidInitializationSettings androidSettings =
        AndroidInitializationSettings('ic_launcher');

    const InitializationSettings initSettings =
        InitializationSettings(android: androidSettings);

    await flutterLocalNotificationsPlugin.initialize(
      initSettings,
      onDidReceiveNotificationResponse: (NotificationResponse details) {
        if (navigatorKey.currentState != null) {
          navigatorKey.currentState!.push(
            MaterialPageRoute(
              builder: (context) => const AlarmRingScreen(
                quote: "Rise and Shine!",
                music: "Morning Vibes",
              ),
            ),
          );
        }
      },
    );
    await AndroidAlarmManager.initialize();
  }

  static Future<void> scheduleAlarm(AlarmModel alarm) async {
    if (!alarm.isActive) return;

    final now = DateTime.now();
    var alarmTime = DateTime(now.year, now.month, now.day, alarm.hour, alarm.minute);

    if (alarmTime.isBefore(now)) {
      alarmTime = alarmTime.add(const Duration(days: 1));
    }

    debugPrint('JAGOO: Scheduling alarm for ${alarmTime.toString()}');

    await AndroidAlarmManager.oneShotAt(
      alarmTime,
      alarm.id.hashCode,
      fireAlarmTopLevel,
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
    debugPrint('JAGOO: Cancelling alarm $id');
    await AndroidAlarmManager.cancel(id.hashCode);
    await flutterLocalNotificationsPlugin.cancel(id.hashCode);
  }
}
