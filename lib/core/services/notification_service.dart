import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;
import '../constants/app_config.dart';
import '../constants/app_strings.dart';

class NotificationService {
  static final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  static Future<void> init() async {
    tz.initializeTimeZones();

    const androidSettings = AndroidInitializationSettings(
      '@mipmap/ic_launcher',
    );

    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    const settings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _plugin.initialize(
      settings: settings,
    );

    final androidPlugin =
        _plugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();

    await androidPlugin?.requestNotificationsPermission();

    final iosPlugin =
        _plugin.resolvePlatformSpecificImplementation<IOSFlutterLocalNotificationsPlugin>();

    await iosPlugin?.requestPermissions(
      alert: true,
      badge: true,
      sound: true,
    );
  }

  static Future<void> scheduleExamReminder({
    required String examId,
    required String subject,
    required DateTime examDate,
  }) async {
    final reminderDate = DateTime(
      examDate.year,
      examDate.month,
      examDate.day - 1,
      AppConfig.examReminderHoursBefore,
      0,
    );

    if (reminderDate.isBefore(DateTime.now())) {
      return;
    }

    final notificationId = examId.hashCode & 0x7fffffff;

    final scheduledDate = tz.TZDateTime.from(
      reminderDate,
      tz.local,
    );

    await _plugin.zonedSchedule(
      id: notificationId,
      title: AppStrings.examReminderTitle,
      body: AppStrings.examReminderBody
          .replaceAll('{subject}', subject)
          .replaceAll('{time}', '24 hours'),
      scheduledDate: scheduledDate,
      notificationDetails: const NotificationDetails(
        android: AndroidNotificationDetails(
          'exam_reminders',
          'Exam Reminders',
          channelDescription: 'Notifications for upcoming exams',
          importance: Importance.high,
          priority: Priority.high,
        ),
        iOS: DarwinNotificationDetails(
          presentAlert: true,
          presentBadge: true,
          presentSound: true,
        ),
      ),
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
    );
  }

  static Future<void> cancelExamReminder(String examId) async {
    final notificationId = examId.hashCode & 0x7fffffff;
    await _plugin.cancel(id: notificationId);
  }

  static Future<void> scheduleStudyReminder() async {
    final now = DateTime.now();
    final scheduledTime = DateTime(
      now.year,
      now.month,
      now.day,
      AppConfig.studyReminderHour,
      0,
    );

    // If time has passed today, schedule for tomorrow
    final reminderDate = scheduledTime.isBefore(now)
        ? scheduledTime.add(const Duration(days: 1))
        : scheduledTime;

    const notificationId = 999999; // Fixed ID for daily study reminder

    final scheduledDate = tz.TZDateTime.from(reminderDate, tz.local);

    await _plugin.zonedSchedule(
      id: notificationId,
      title: AppStrings.studyReminderTitle,
      body: AppStrings.studyReminderBody,
      scheduledDate: scheduledDate,
      notificationDetails: const NotificationDetails(
        android: AndroidNotificationDetails(
          'study_reminders',
          'Study Reminders',
          channelDescription: 'Daily study time reminders',
          importance: Importance.defaultImportance,
          priority: Priority.defaultPriority,
        ),
        iOS: DarwinNotificationDetails(
          presentAlert: true,
          presentBadge: true,
          presentSound: true,
        ),
      ),
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      matchDateTimeComponents: DateTimeComponents.time, // Repeat daily
    );
  }

  static Future<void> cancelStudyReminder() async {
    const notificationId = 999999;
    await _plugin.cancel(id: notificationId);
  }
}