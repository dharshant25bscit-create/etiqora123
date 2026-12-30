import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;
import '../data/daily_facts_data.dart';

class ReminderPreference {
  const ReminderPreference({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.cadence,
    required this.enabled,
    required this.time,
  });

  final int id;
  final String title;
  final String subtitle;
  final String cadence;
  final bool enabled;
  final TimeOfDay time;

  ReminderPreference copyWith({
    bool? enabled,
    TimeOfDay? time,
  }) {
    return ReminderPreference(
      id: id,
      title: title,
      subtitle: subtitle,
      cadence: cadence,
      enabled: enabled ?? this.enabled,
      time: time ?? this.time,
    );
  }
}

class NotificationService extends ChangeNotifier {
  NotificationService._();

  static final NotificationService instance = NotificationService._();

  static const int dailyTipId = 1001;
  static const int checklistId = 1002;
  static const int newGuidesId = 1003;

  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();
  bool _initialized = false;

  final Map<int, ReminderPreference> _reminders = {
    dailyTipId: const ReminderPreference(
      id: dailyTipId,
      title: 'Daily Cultural Tip',
      subtitle: 'Receive one bite-sized cultural etiquette fact every morning.',
      cadence: 'Every day',
      enabled: true,
      time: TimeOfDay(hour: 9, minute: 0),
    ),
    checklistId: const ReminderPreference(
      id: checklistId,
      title: 'Etiquette Checklist',
      subtitle: 'A gentle nudge to complete your next cultural etiquette topic.',
      cadence: 'Every day',
      enabled: true,
      time: TimeOfDay(hour: 18, minute: 30),
    ),
    newGuidesId: const ReminderPreference(
      id: newGuidesId,
      title: 'New Cultural Guides',
      subtitle: 'Discover newly featured countries, festivals, and customs.',
      cadence: 'Weekly · Sundays',
      enabled: true,
      time: TimeOfDay(hour: 11, minute: 0),
    ),
  };

  List<ReminderPreference> get reminders => _reminders.values.toList();

  int get activeCount =>
      _reminders.values.where((reminder) => reminder.enabled).length;

  Future<void> initialize() async {
    if (_initialized) return;
    try {
      tz_data.initializeTimeZones();
      const androidSettings =
          AndroidInitializationSettings('@mipmap/ic_launcher');
      const darwinSettings = DarwinInitializationSettings(
        requestAlertPermission: true,
        requestBadgePermission: true,
        requestSoundPermission: true,
      );
      const settings = InitializationSettings(
        android: androidSettings,
        iOS: darwinSettings,
        macOS: darwinSettings,
      );
      await _plugin.initialize(settings);
      _initialized = true;
    } catch (_) {
      // Safe fallback on unsupported platforms (e.g. desktop/tests).
    }
  }

  Future<void> toggleReminder(int id, bool enabled) async {
    final current = _reminders[id];
    if (current == null) return;
    _reminders[id] = current.copyWith(enabled: enabled);
    notifyListeners();
    await _syncSchedule(_reminders[id]!);
  }

  Future<void> updateTime(int id, TimeOfDay time) async {
    final current = _reminders[id];
    if (current == null) return;
    _reminders[id] = current.copyWith(time: time);
    notifyListeners();
    if (_reminders[id]!.enabled) {
      await _syncSchedule(_reminders[id]!);
    }
  }

  Future<void> _syncSchedule(ReminderPreference reminder) async {
    await initialize();
    if (!_initialized) return;

    try {
      if (!reminder.enabled) {
        await _plugin.cancel(reminder.id);
        return;
      }

      const details = NotificationDetails(
        android: AndroidNotificationDetails(
          'etiqora_reminders',
          'Etiqora Cultural Reminders',
          channelDescription:
              'Reminders for daily cultural tips, checklist progress, and new guides.',
          importance: Importance.defaultImportance,
          priority: Priority.defaultPriority,
        ),
        iOS: DarwinNotificationDetails(),
      );

      final scheduled = _nextInstanceOfTime(reminder.time);
      final body = _messageForReminder(reminder.id);

      await _plugin.zonedSchedule(
        reminder.id,
        'Etiqora · ${reminder.title}',
        body,
        scheduled,
        details,
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.absoluteTime,
        matchDateTimeComponents: reminder.id == newGuidesId
            ? DateTimeComponents.dayOfWeekAndTime
            : DateTimeComponents.time,
      );
    } catch (_) {
      // Scheduling gracefully no-ops when platform channels are unavailable.
    }
  }

  Future<String> sendPreviewNotification(int id) async {
    final reminder = _reminders[id] ?? _reminders[dailyTipId]!;
    final body = _messageForReminder(reminder.id);

    await initialize();
    if (_initialized) {
      try {
        const details = NotificationDetails(
          android: AndroidNotificationDetails(
            'etiqora_reminders',
            'Etiqora Cultural Reminders',
            channelDescription:
                'Reminders for daily cultural tips, checklist progress, and new guides.',
            importance: Importance.high,
            priority: Priority.high,
          ),
          iOS: DarwinNotificationDetails(),
        );
        await _plugin.show(
          reminder.id + 500,
          'Etiqora · ${reminder.title}',
          body,
          details,
        );
      } catch (_) {
        // Fall through to returning the preview message for in-app display.
      }
    }
    return body;
  }

  tz.TZDateTime _nextInstanceOfTime(TimeOfDay time) {
    final now = tz.TZDateTime.now(tz.local);
    var scheduled = tz.TZDateTime(
      tz.local,
      now.year,
      now.month,
      now.day,
      time.hour,
      time.minute,
    );
    if (scheduled.isBefore(now)) {
      scheduled = scheduled.add(const Duration(days: 1));
    }
    return scheduled;
  }

  String _messageForReminder(int id) {
    switch (id) {
      case dailyTipId:
        final tip = getDailyEtiquetteFact();
        return '${tip.flag} ${tip.countryName}: ${tip.topic} — ${tip.fact}';
      case checklistId:
        return 'Take 2 minutes to check off your next cultural etiquette topic today.';
      case newGuidesId:
        return 'Explore featured countries, festivals, and newly added etiquette guides in Etiqora.';
      default:
        return 'Continue your global cultural journey with Etiqora.';
    }
  }
}
