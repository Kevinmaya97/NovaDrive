import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/country_config.dart';
import 'database_connection.dart';

part 'nova_database.g.dart';

class MoneyEntries extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get kind => text()();
  TextColumn get category => text()();
  TextColumn get platform => text().withDefault(const Constant(''))();
  IntColumn get amount => integer()();
  IntColumn get amountMinor => integer().withDefault(const Constant(0))();
  IntColumn get commission => integer().withDefault(const Constant(0))();
  IntColumn get serviceFeeMinor => integer().withDefault(const Constant(0))();
  IntColumn get grossMinor => integer().withDefault(const Constant(0))();
  IntColumn get taxMinor => integer().withDefault(const Constant(0))();
  IntColumn get withholdingMinor => integer().withDefault(const Constant(0))();
  TextColumn get modality => text().withDefault(const Constant('automovil'))();
  TextColumn get commissionBasis =>
      text().withDefault(const Constant('gross'))();
  RealColumn get distanceKm => real().withDefault(const Constant(0))();
  RealColumn get fuelLiters => real().withDefault(const Constant(0))();
  IntColumn get odometerAt => integer().nullable()();
  IntColumn get durationMinutes => integer().withDefault(const Constant(0))();
  DateTimeColumn get occurredAt => dateTime().withDefault(currentDateAndTime)();
}

class Vehicles extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get brand => text()();
  TextColumn get model => text()();
  IntColumn get year => integer()();
  TextColumn get type => text().withDefault(const Constant('Automóvil'))();
  TextColumn get fuelType => text().withDefault(const Constant('Gasolina'))();
  IntColumn get odometer => integer().withDefault(const Constant(0))();
  TextColumn get imagePath => text().nullable()();
}

class MaintenanceRecords extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get kind => text()();
  TextColumn get title => text()();
  TextColumn get description => text().withDefault(const Constant(''))();
  DateTimeColumn get dueAt => dateTime().nullable()();
  IntColumn get dueOdometer => integer().nullable()();
  DateTimeColumn get completedAt => dateTime().nullable()();
  IntColumn get odometer => integer().nullable()();
  IntColumn get cost => integer().nullable()();
}

class Shifts extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get startedAt => dateTime()();
  DateTimeColumn get endedAt => dateTime().nullable()();
  DateTimeColumn get pausedAt => dateTime().nullable()();
  IntColumn get pausedSeconds => integer().withDefault(const Constant(0))();
  TextColumn get status => text().withDefault(const Constant('active'))();
  IntColumn get dailyGoal => integer().withDefault(const Constant(200000))();
}

class Goals extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text()();
  IntColumn get target => integer()();
  IntColumn get saved => integer().withDefault(const Constant(0))();
  DateTimeColumn get dueAt => dateTime().nullable()();
}

class PlatformSettings extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get countryCode => text()();
  TextColumn get name => text()();
  TextColumn get modality => text()();
  TextColumn get feeType => text().withDefault(const Constant('percent'))();
  RealColumn get rate => real().withDefault(const Constant(0))();
  IntColumn get fixedMinor => integer().withDefault(const Constant(0))();
  BoolColumn get confirmed => boolean().withDefault(const Constant(false))();
  BoolColumn get enabled => boolean().withDefault(const Constant(true))();
}

class DriverSettings extends Table {
  IntColumn get id => integer()();
  TextColumn get countryCode => text()();
  TextColumn get currency => text()();
  TextColumn get fuelUnit => text()();
  @override
  Set<Column> get primaryKey => {id};
}

@DriftDatabase(
  tables: [
    MoneyEntries,
    Vehicles,
    MaintenanceRecords,
    Shifts,
    Goals,
    PlatformSettings,
    DriverSettings,
  ],
)
class NovaDatabase extends _$NovaDatabase {
  NovaDatabase() : super(openNovaConnection());
  NovaDatabase.forTesting(super.executor);

  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) => m.createAll(),
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        await m.addColumn(moneyEntries, moneyEntries.serviceFeeMinor);
        await m.addColumn(moneyEntries, moneyEntries.grossMinor);
        await m.addColumn(moneyEntries, moneyEntries.taxMinor);
        await m.addColumn(moneyEntries, moneyEntries.withholdingMinor);
        await m.addColumn(moneyEntries, moneyEntries.modality);
        await m.addColumn(moneyEntries, moneyEntries.commissionBasis);
        await m.createTable(platformSettings);
        await m.createTable(driverSettings);
      }
      if (from < 3) {
        await m.addColumn(moneyEntries, moneyEntries.amountMinor);
        await customStatement(
          'UPDATE money_entries SET amount_minor = '
          'CASE WHEN gross_minor != 0 THEN gross_minor ELSE amount * 100 END',
        );
      }
    },
  );

  Stream<List<PlatformSetting>> watchPlatforms(String countryCode) =>
      (select(platformSettings)
            ..where((t) => t.countryCode.equals(countryCode))
            ..orderBy([(t) => OrderingTerm.asc(t.name)]))
          .watch();

  Stream<DriverSetting?> watchDriverSettings() => (select(
    driverSettings,
  )..where((t) => t.id.equals(1))).watchSingleOrNull();

  Future<void> initializeCountry(CountryConfig country) async {
    final saved = await (select(
      driverSettings,
    )..where((t) => t.id.equals(1))).getSingleOrNull();
    if (saved == null || saved.countryCode != country.code) {
      await into(driverSettings).insertOnConflictUpdate(
        DriverSettingsCompanion.insert(
          id: const Value(1),
          countryCode: country.code,
          currency: country.currency,
          fuelUnit: country.fuelUnit,
        ),
      );
    }
    final existing = await (select(
      platformSettings,
    )..where((t) => t.countryCode.equals(country.code))).get();
    for (final platform in country.platforms) {
      if (platform.name == 'Plataforma personalizada') continue;
      for (final modality in rideModalities) {
        if (existing.any(
          (e) => e.name == platform.name && e.modality == modality,
        )) {
          continue;
        }
        await into(platformSettings).insert(
          PlatformSettingsCompanion.insert(
            countryCode: country.code,
            name: platform.name,
            modality: modality,
            rate: Value(platform.suggestedCommission ?? 0),
            feeType: Value(
              platform.suggestedCommission == null ? 'variable' : 'percent',
            ),
          ),
        );
      }
    }
  }

  Future<void> savePlatform(PlatformSettingsCompanion setting) async {
    if (setting.id.present) {
      await (update(
        platformSettings,
      )..where((t) => t.id.equals(setting.id.value))).write(setting);
    } else {
      await into(platformSettings).insert(setting);
    }
  }

  Future<void> setFuelUnit(String unit) =>
      (update(driverSettings)..where((t) => t.id.equals(1))).write(
        DriverSettingsCompanion(fuelUnit: Value(unit)),
      );

  Stream<List<MoneyEntry>> watchEntries() => (select(
    moneyEntries,
  )..orderBy([(t) => OrderingTerm.desc(t.occurredAt)])).watch();

  Stream<Vehicle?> watchVehicle() =>
      (select(vehicles)..limit(1)).watchSingleOrNull();

  Stream<List<MaintenanceRecord>> watchMaintenance() => (select(
    maintenanceRecords,
  )..orderBy([(t) => OrderingTerm.desc(t.completedAt)])).watch();

  Stream<List<Shift>> watchShifts() => (select(
    shifts,
  )..orderBy([(t) => OrderingTerm.desc(t.startedAt)])).watch();

  Stream<List<Goal>> watchGoals() => select(goals).watch();

  Future<int> addEntry(MoneyEntriesCompanion entry) =>
      into(moneyEntries).insert(entry);
  Future<int> addMaintenance(MaintenanceRecordsCompanion entry) =>
      into(maintenanceRecords).insert(entry);
  Future<int> addShift(ShiftsCompanion shift) => into(shifts).insert(shift);
  Future<void> beginShift() async {
    final at = DateTime.now();
    await transaction(() async {
      final open = await (select(
        shifts,
      )..where((s) => s.endedAt.isNull())).get();
      for (final shift in open) {
        await updateShift(
          shift.copyWith(
            status: 'finished',
            endedAt: Value(at),
            pausedAt: const Value(null),
            pausedSeconds:
                shift.pausedSeconds +
                (shift.pausedAt == null
                    ? 0
                    : at.difference(shift.pausedAt!).inSeconds),
          ),
        );
      }
      await addShift(
        ShiftsCompanion.insert(startedAt: at, dailyGoal: const Value(0)),
      );
    });
  }

  Future<bool> updateShift(Shift shift) => update(shifts).replace(shift);
  Future<int> addGoal(GoalsCompanion goal) => into(goals).insert(goal);
  Future<bool> updateGoal(Goal goal) => update(goals).replace(goal);
  Future<int> saveVehicle(VehiclesCompanion vehicle) =>
      into(vehicles).insertOnConflictUpdate(vehicle);
}

int entryAmountMinor(MoneyEntry entry) =>
    entry.amountMinor != 0 ? entry.amountMinor : entry.amount * 100;
int entryCommissionMinor(MoneyEntry entry) => entry.grossMinor != 0
    ? entry.serviceFeeMinor + entry.taxMinor + entry.withholdingMinor
    : entry.commission * 100;
int entryNetMinor(MoneyEntry entry) =>
    entryAmountMinor(entry) - entryCommissionMinor(entry);

final databaseProvider = Provider<NovaDatabase>((ref) {
  final db = NovaDatabase();
  ref.onDispose(db.close);
  return db;
});

final entriesProvider = StreamProvider<List<MoneyEntry>>(
  (ref) => ref.watch(databaseProvider).watchEntries(),
);
final vehicleProvider = StreamProvider<Vehicle?>(
  (ref) => ref.watch(databaseProvider).watchVehicle(),
);
final maintenanceProvider = StreamProvider<List<MaintenanceRecord>>(
  (ref) => ref.watch(databaseProvider).watchMaintenance(),
);
final shiftsProvider = StreamProvider<List<Shift>>(
  (ref) => ref.watch(databaseProvider).watchShifts(),
);
final goalsProvider = StreamProvider<List<Goal>>(
  (ref) => ref.watch(databaseProvider).watchGoals(),
);
final platformsProvider = StreamProvider<List<PlatformSetting>>(
  (ref) => ref.watch(databaseProvider).watchPlatforms(currentCountry.code),
);
final driverSettingsProvider = StreamProvider<DriverSetting?>(
  (ref) => ref.watch(databaseProvider).watchDriverSettings(),
);
