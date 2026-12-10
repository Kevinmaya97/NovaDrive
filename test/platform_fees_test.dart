import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:novadriver/core/country_config.dart';
import 'package:novadriver/core/formatters.dart';
import 'package:novadriver/core/ride_fees.dart';
import 'package:novadriver/data/nova_database.dart';
import 'package:novadriver/features/platforms/platforms_screen.dart';
import 'package:sqlite3/sqlite3.dart' as sqlite;
import 'package:novadriver/core/theme/nova_theme.dart';
import 'package:novadriver/core/widgets/record_sheet.dart';

void main() {
  testWidgets('platform management fits a 360 dp phone', (tester) async {
    tester.view.physicalSize = const Size(360, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });
    countryPreference.value = 'CO';
    final db = NovaDatabase.forTesting(NativeDatabase.memory());
    await db.initializeCountry(countries.first);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [databaseProvider.overrideWithValue(db)],
        child: MaterialApp(
          theme: NovaTheme.dark,
          home: const PlatformsScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Mis plataformas'), findsOneWidget);
    expect(find.text('Cabify'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 1));
    await tester.runAsync(db.close);
  });

  testWidgets('decimal expenses keep their cents in SQLite', (tester) async {
    countryPreference.value = 'MX';
    final db = NovaDatabase.forTesting(NativeDatabase.memory());
    await tester.pumpWidget(
      ProviderScope(
        overrides: [databaseProvider.overrideWithValue(db)],
        child: MaterialApp(
          theme: NovaTheme.dark,
          home: Scaffold(
            body: Builder(
              builder: (context) => TextButton(
                onPressed: () => showRecordSheet(context, RecordType.expense),
                child: const Text('Abrir gasto'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Abrir gasto'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField).at(0), 'Peaje');
    await tester.enterText(find.byType(TextFormField).at(1), '50,50');
    await tester.tap(find.text('Guardar registro'));
    await tester.pumpAndSettle();
    final expense = (await db.select(db.moneyEntries).get()).single;
    expect(expense.amountMinor, -5050);
    expect(entryAmountMinor(expense), -5050);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 1));
    await tester.runAsync(db.close);
  });

  test('country estimates, currencies and default fuel units', () {
    final expected = <String, Map<String, double>>{
      'CO': {'inDrive': 10, 'Uber': 25, 'DiDi': 15, 'Cabify': 20, 'Yango': 15},
      'MX': {'inDrive': 12, 'Uber': 25, 'DiDi': 20, 'Cabify': 20},
      'EC': {'inDrive': 9.5, 'Uber': 25, 'DiDi': 15, 'Cabify': 25},
      'PE': {'inDrive': 10, 'Uber': 25, 'DiDi': 20, 'Cabify': 20, 'Yango': 15},
      'AR': {'inDrive': 10, 'Uber': 25, 'DiDi': 15, 'Cabify': 25},
      'CL': {'inDrive': 10, 'Uber': 25, 'DiDi': 15, 'Cabify': 20},
      'ES': {'Uber': 25, 'Cabify': 25, 'Bolt': 20, 'FREENOW': 15},
    };
    final units = {
      'CO': 'gal',
      'MX': 'L',
      'EC': 'gal',
      'PE': 'gal',
      'AR': 'L',
      'CL': 'L',
      'ES': 'L',
    };
    for (final country in countries) {
      expect(country.fuelUnit, units[country.code]);
      final rates = {
        for (final p in country.platforms) p.name: p.suggestedCommission,
      };
      for (final entry in expected[country.code]!.entries) {
        expect(rates[entry.key], entry.value);
      }
      expect(rates['Viajes particulares'], 0);
      expect(rates.containsKey('Plataforma personalizada'), true);
    }
  });

  test('upgrading an existing database preserves previous rides', () async {
    final old = sqlite.sqlite3.openInMemory();
    old.execute('''CREATE TABLE money_entries (
      id INTEGER PRIMARY KEY AUTOINCREMENT, kind TEXT NOT NULL,
      category TEXT NOT NULL, platform TEXT NOT NULL DEFAULT '',
      amount INTEGER NOT NULL, commission INTEGER NOT NULL DEFAULT 0,
      distance_km REAL NOT NULL DEFAULT 0, fuel_liters REAL NOT NULL DEFAULT 0,
      odometer_at INTEGER, duration_minutes INTEGER NOT NULL DEFAULT 0,
      occurred_at INTEGER NOT NULL DEFAULT 0)''');
    old.execute(
      "INSERT INTO money_entries (kind, category, platform, amount, commission) VALUES ('ride', 'Carrera', 'inDrive', 3000, 300)",
    );
    old.execute('PRAGMA user_version = 1');
    final db = NovaDatabase.forTesting(NativeDatabase.opened(old));
    final ride = (await db.select(db.moneyEntries).get()).single;
    expect(ride.amount, 3000);
    expect(ride.amountMinor, 300000);
    expect(ride.commission, 300);
    expect(ride.serviceFeeMinor, 0);
    expect(ride.modality, 'automovil');
    await db.close();
  });

  test('independent modalities, local changes and historical fees', () async {
    final db = NovaDatabase.forTesting(NativeDatabase.memory());
    final co = countries.first;
    await db.initializeCountry(co);
    final initial = await db.select(db.platformSettings).get();
    final moto = initial.singleWhere(
      (p) => p.name == 'inDrive' && p.modality == 'motocicleta',
    );
    final car = initial.singleWhere(
      (p) => p.name == 'inDrive' && p.modality == 'automovil',
    );
    expect(moto.rate, 10);
    expect(moto.confirmed, false);
    await db.savePlatform(
      PlatformSettingsCompanion(
        id: Value(moto.id),
        rate: const Value(12),
        confirmed: const Value(true),
      ),
    );
    await db.setFuelUnit('L');
    await db.initializeCountry(co);
    final updated = await db.select(db.platformSettings).get();
    expect(updated.singleWhere((p) => p.id == moto.id).rate, 12);
    expect(updated.singleWhere((p) => p.id == car.id).rate, 10);
    expect((await db.select(db.driverSettings).get()).single.fuelUnit, 'L');
    await db.addEntry(
      MoneyEntriesCompanion.insert(
        kind: 'ride',
        category: 'Carrera',
        platform: const Value('inDrive'),
        modality: const Value('motocicleta'),
        amount: 3000,
        commission: const Value(356),
        serviceFeeMinor: const Value(29950),
        taxMinor: const Value(5691),
      ),
    );
    await db.savePlatform(
      PlatformSettingsCompanion(id: Value(moto.id), rate: const Value(15)),
    );
    final saved = (await db.select(db.moneyEntries).get()).single;
    expect(saved.serviceFeeMinor, 29950);
    expect(saved.taxMinor, 5691);
    expect(saved.commission, 356);
    await db.close();
  });

  test('actual inDrive service fee and VAT stay separate', () {
    expect(parseMoneyMinor('299.50'), 29950);
    expect(parseMoneyMinor('56,91'), 5691);
    expect(parseMoneyMinor('1.000'), 100000);
    final fees = calculateRideFees(
      enteredMinor: 300000,
      enteredReceived: false,
      feeType: 'variable',
      rate: 0,
      fixedServiceMinor: 29950,
      taxMinor: 5691,
      withholdingMinor: 0,
    );
    expect(fees.receivedMinor, 264359);
    final fromNet = calculateRideFees(
      enteredMinor: 264359,
      enteredReceived: true,
      feeType: 'variable',
      rate: 0,
      fixedServiceMinor: 29950,
      taxMinor: 5691,
      withholdingMinor: 0,
    );
    expect(fromNet.grossMinor, 300000);
    expect(fuelToLiters(1, 'gal'), closeTo(3.785411784, 0.000001));
  });
}
