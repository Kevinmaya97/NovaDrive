import 'package:clock/clock.dart';
import 'package:drift/drift.dart' show Value;

import 'nova_database.dart';

/// Development-only records used for screenshot comparison. Never loaded in a normal install.
Future<void> seedVisualFixture(NovaDatabase db) async {
  final now = clock.now();
  final today = DateTime(now.year, now.month, now.day);
  await db.saveVehicle(
    const VehiclesCompanion(
      brand: Value('Toyota'),
      model: Value('Corolla'),
      year: Value(2020),
      type: Value('Automóvil'),
      fuelType: Value('Gasolina'),
      odometer: Value(87540),
    ),
  );
  for (var i = 0; i < 18; i++) {
    await db.addEntry(
      MoneyEntriesCompanion.insert(
        kind: 'ride',
        category: 'Carrera',
        platform: const Value('inDrive'),
        amount: i == 17 ? 18500 : 14500,
        commission: Value(i == 17 ? 2800 : 1600),
        distanceKm: Value(i == 17 ? 5.7 : 96.7 / 17),
        durationMinutes: Value(i == 17 ? 30 : 24),
        occurredAt: Value(today.add(Duration(hours: 7, minutes: i * 24))),
      ),
    );
  }
  await db.addEntry(
    MoneyEntriesCompanion.insert(
      kind: 'fuel',
      category: 'Combustible',
      platform: const Value('Terpel'),
      amount: -52600,
      fuelLiters: const Value(11.55),
      odometerAt: const Value(87540),
      occurredAt: Value(today.add(const Duration(hours: 13, minutes: 50))),
    ),
  );
  await db.addEntry(
    MoneyEntriesCompanion.insert(
      kind: 'fuel',
      category: 'Combustible',
      amount: -45000,
      fuelLiters: const Value(10.8),
      odometerAt: const Value(87410),
      occurredAt: Value(today.subtract(const Duration(days: 10))),
    ),
  );
  await db.addEntry(
    MoneyEntriesCompanion.insert(
      kind: 'ride',
      category: 'Carrera',
      amount: 220000,
      distanceKm: const Value(283.5),
      occurredAt: Value(
        today.subtract(const Duration(days: 10)).add(const Duration(hours: 8)),
      ),
    ),
  );
  await db.addEntry(
    MoneyEntriesCompanion.insert(
      kind: 'ride',
      category: 'Carrera',
      platform: const Value('inDrive'),
      amount: 174000,
      occurredAt: Value(
        today.subtract(const Duration(days: 1)).add(const Duration(hours: 15)),
      ),
    ),
  );
  const older = [150000, 142000, 195000, 163000, 210000];
  for (var i = 0; i < older.length; i++) {
    await db.addEntry(
      MoneyEntriesCompanion.insert(
        kind: 'ride',
        category: 'Carrera',
        amount: older[i],
        occurredAt: Value(
          today.subtract(Duration(days: 6 - i)).add(const Duration(hours: 16)),
        ),
      ),
    );
  }
  await db.addEntry(
    MoneyEntriesCompanion.insert(
      kind: 'expense',
      category: 'Alimentación',
      amount: -12000,
      occurredAt: Value(
        today.subtract(const Duration(days: 1)).add(const Duration(hours: 14)),
      ),
    ),
  );
  await db.addShift(
    ShiftsCompanion.insert(
      startedAt: today.add(const Duration(hours: 7)),
      dailyGoal: const Value(200000),
    ),
  );
  final plans = [
    ('oil', 'Cambio de aceite', 'Cada 10.000 km', null, 89000),
    ('tires', 'Llantas', 'Revisión y rotación', null, 92540),
    ('brakes', 'Frenos', 'Revisión preventiva', null, 100000),
    (
      'soat',
      'SOAT',
      'Documento obligatorio',
      now.add(const Duration(days: 49)),
      null,
    ),
    (
      'inspection',
      'Revisión tecnomecánica',
      'Certificado de revisión',
      now.add(const Duration(days: 93)),
      null,
    ),
  ];
  for (final plan in plans) {
    await db.addMaintenance(
      MaintenanceRecordsCompanion.insert(
        kind: plan.$1,
        title: plan.$2,
        description: Value(plan.$3),
        dueAt: Value(plan.$4),
        dueOdometer: Value(plan.$5),
      ),
    );
  }
  final history = [
    ('Cambio de aceite y filtro', 82300, 240000, 16),
    ('Alineación y balanceo', 80950, 120000, 35),
    ('Cambio de pastillas de freno', 79600, 320000, 49),
  ];
  for (final item in history) {
    await db.addMaintenance(
      MaintenanceRecordsCompanion.insert(
        kind: 'other',
        title: item.$1,
        odometer: Value(item.$2),
        cost: Value(item.$3),
        completedAt: Value(today.subtract(Duration(days: item.$4))),
      ),
    );
  }
}
