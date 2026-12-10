import 'dart:io';

import 'package:flutter/foundation.dart';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/data/latest.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

import '../../data/nova_database.dart';

class NovaReminders {
  NovaReminders._();
  static final instance = NovaReminders._();
  final plugin = FlutterLocalNotificationsPlugin();
  bool initialized = false;

  Future<void> initialize() async {
    if (initialized || kIsWeb || !Platform.isAndroid) return;
    tzdata.initializeTimeZones();
    tz.setLocalLocation(tz.getLocation('America/Bogota'));
    await plugin.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
      ),
    );
    initialized = true;
  }

  Future<bool> enable(NovaDatabase db) async {
    await initialize();
    if (kIsWeb || !Platform.isAndroid) return false;
    final android = plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    final granted = await android?.requestNotificationsPermission() ?? false;
    if (!granted) return false;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('reminders_enabled', true);
    await schedule(db);
    return true;
  }

  Future<void> schedule(NovaDatabase db) async {
    if (kIsWeb || !Platform.isAndroid) return;
    final prefs = await SharedPreferences.getInstance();
    if (prefs.getBool('reminders_enabled') != true) return;
    await initialize();
    await plugin.cancelAll();
    final records = await db.select(db.maintenanceRecords).get();
    for (final record in records.where(
      (r) => r.completedAt == null && r.dueAt != null,
    )) {
      final reminder = DateTime(
        record.dueAt!.year,
        record.dueAt!.month,
        record.dueAt!.day,
        9,
      ).subtract(const Duration(days: 7));
      if (!reminder.isAfter(DateTime.now())) continue;
      await plugin.zonedSchedule(
        id: record.id,
        title: 'Próximo vencimiento: ${record.title}',
        body: 'Revisa tu recordatorio en NovaDriver.',
        scheduledDate: tz.TZDateTime.from(reminder, tz.local),
        notificationDetails: const NotificationDetails(
          android: AndroidNotificationDetails(
            'vehicle_reminders',
            'Recordatorios del vehículo',
            channelDescription: 'Avisos de mantenimiento y documentación',
            importance: Importance.defaultImportance,
          ),
        ),
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      );
    }
  }
}
