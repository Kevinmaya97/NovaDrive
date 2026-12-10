import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:novadriver/core/country_config.dart';
import 'package:novadriver/core/theme/nova_theme.dart';
import 'package:novadriver/core/widgets/record_sheet.dart';
import 'package:novadriver/data/nova_database.dart';
import 'package:novadriver/data/shift_summary.dart';
import 'package:novadriver/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() async => initializeDateFormatting());

  test(
    'all supported countries have distinct currencies, documents and platforms',
    () {
      expect(countries.map((c) => c.code).toSet().length, 7);
      for (final country in countries) {
        expect(country.currency, isNotEmpty);
        expect(country.documents.length, greaterThanOrEqualTo(2));
        expect(country.platforms, isNotEmpty);
      }
      expect(
        countries.firstWhere((c) => c.code == 'CL').documents.first.title,
        'SOAP',
      );
      expect(
        countries.firstWhere((c) => c.code == 'PE').documents.first.title,
        'SOAT o CAT',
      );
    },
  );

  test(
    'a new database is empty and shift summaries respect their boundaries',
    () async {
      final db = NovaDatabase.forTesting(NativeDatabase.memory());
      expect(await db.select(db.moneyEntries).get(), isEmpty);
      expect(await db.select(db.vehicles).get(), isEmpty);
      expect(await db.select(db.shifts).get(), isEmpty);
      final today = DateTime.now().subtract(const Duration(hours: 2));
      final yesterday = today.subtract(const Duration(days: 1));
      await db.addShift(
        ShiftsCompanion.insert(
          startedAt: yesterday,
          endedAt: Value(yesterday.add(const Duration(hours: 8))),
          status: const Value('finished'),
        ),
      );
      await db.addShift(ShiftsCompanion.insert(startedAt: today));
      await db.addEntry(
        MoneyEntriesCompanion.insert(
          kind: 'ride',
          category: 'Carrera',
          amount: 180000,
          occurredAt: Value(yesterday.add(const Duration(hours: 1))),
        ),
      );
      await db.addEntry(
        MoneyEntriesCompanion.insert(
          kind: 'ride',
          category: 'Carrera',
          amount: 20000,
          occurredAt: Value(today.add(const Duration(hours: 1))),
        ),
      );
      final shifts = await db.select(db.shifts).get();
      final entries = await db.select(db.moneyEntries).get();
      expect(
        ShiftSummary.from(entriesForShift(shifts.first, entries)).net,
        180000,
      );
      expect(
        ShiftSummary.from(entriesForShift(shifts.last, entries)).net,
        20000,
      );
      await db.beginShift();
      final afterRestart = await db.select(db.shifts).get();
      expect(afterRestart.where((shift) => shift.endedAt == null).length, 1);
      expect(afterRestart.last.dailyGoal, 0);
      expect(
        ShiftSummary.from(entriesForShift(afterRestart.last, entries)).net,
        0,
      );
      await db.close();
    },
  );

  testWidgets('first launch opens country setup without sample data', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final db = NovaDatabase.forTesting(NativeDatabase.memory());
    await tester.pumpWidget(
      ProviderScope(
        overrides: [databaseProvider.overrideWithValue(db)],
        child: const NovaDriverApp(),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('1. Escoge tu país'), findsOneWidget);
    expect(await db.select(db.moneyEntries).get(), isEmpty);
    expect(await db.select(db.vehicles).get(), isEmpty);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 1));
    await tester.runAsync(db.close);
  });

  testWidgets('setup saves the country, driver and vehicle locally', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1170, 6000);
    tester.view.devicePixelRatio = 3;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });
    SharedPreferences.setMockInitialValues({});
    final db = NovaDatabase.forTesting(NativeDatabase.memory());
    await tester.pumpWidget(
      ProviderScope(
        overrides: [databaseProvider.overrideWithValue(db)],
        child: const NovaDriverApp(),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byType(DropdownButtonFormField<CountryConfig>));
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('PEN').last);
    await tester.pumpAndSettle();
    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'Ana');
    await tester.enterText(fields.at(1), 'Toyota');
    await tester.enterText(fields.at(2), 'Corolla');
    await tester.enterText(fields.at(3), '2022');
    await tester.enterText(fields.at(4), '12345');
    await tester.ensureVisible(find.text('Empezar con mis datos'));
    await tester.tap(find.text('Empezar con mis datos'));
    await tester.pumpAndSettle();
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('country_code'), 'PE');
    expect(prefs.getString('currency'), 'PEN');
    expect(prefs.getString('driver_name'), 'Ana');
    final vehicles = await db.select(db.vehicles).get();
    expect(vehicles.single.brand, 'Toyota');
    expect(vehicles.single.odometer, 12345);
    expect(await db.select(db.moneyEntries).get(), isEmpty);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 1));
    await tester.runAsync(db.close);
  });

  testWidgets('a Colombian inDrive ride preloads and saves its commission', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    countryPreference.value = 'CO';
    final db = NovaDatabase.forTesting(NativeDatabase.memory());
    await tester.pumpWidget(
      ProviderScope(
        overrides: [databaseProvider.overrideWithValue(db)],
        child: MaterialApp(
          theme: NovaTheme.dark,
          home: Scaffold(
            body: Builder(
              builder: (context) => TextButton(
                onPressed: () => showRecordSheet(context, RecordType.ride),
                child: const Text('Abrir carrera'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Abrir carrera'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField).first, '100000');
    await tester.tap(find.byType(DropdownButtonFormField<PlatformSetting>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('inDrive').last);
    await tester.pumpAndSettle();
    final fields = tester
        .widgetList<TextFormField>(find.byType(TextFormField))
        .toList();
    expect(fields[1].controller!.text, '10');
    await tester.ensureVisible(find.text('Guardar registro'));
    await tester.tap(find.text('Guardar registro'));
    await tester.pumpAndSettle();
    expect(await db.select(db.moneyEntries).get(), isEmpty);
    await tester.ensureVisible(
      find.text('Confirmé los cobros de esta carrera'),
    );
    await tester.tap(find.text('Confirmé los cobros de esta carrera'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Guardar registro'));
    await tester.tap(find.text('Guardar registro'));
    await tester.pumpAndSettle();
    final entries = await db.select(db.moneyEntries).get();
    expect(entries.single.platform, 'inDrive');
    expect(entries.single.amount, 100000);
    expect(entries.single.commission, 10000);
    expect(entries.single.serviceFeeMinor, 1000000);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 1));
    await tester.runAsync(db.close);
  });
}
