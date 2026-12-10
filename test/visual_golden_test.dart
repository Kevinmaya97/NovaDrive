import 'package:clock/clock.dart';
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/services.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';
import 'package:novadriver/data/nova_database.dart';
import 'package:novadriver/data/visual_fixture.dart';
import 'package:novadriver/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() async {
    await initializeDateFormatting('es_CO');
    await (FontLoader(
      'Inter',
    )..addFont(rootBundle.load('assets/fonts/Inter.ttf'))).load();
    await (FontLoader(
      'MaterialIcons',
    )..addFont(rootBundle.load('fonts/MaterialIcons-Regular.otf'))).load();
  });

  Future<NovaDatabase> openFixture(
    WidgetTester tester,
    Size size, {
    bool seed = true,
  }) async {
    tester.view.physicalSize = Size(size.width * 3, size.height * 3);
    tester.view.devicePixelRatio = 3;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });
    SharedPreferences.setMockInitialValues({
      'onboarding_complete': true,
      'driver_name': 'Carlos',
      'currency': 'COP',
      'country_code': 'CO',
    });
    final db = NovaDatabase.forTesting(NativeDatabase.memory());
    if (seed) await seedVisualFixture(db);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [databaseProvider.overrideWithValue(db)],
        child: const NovaDriverApp(),
      ),
    );
    await tester.pumpAndSettle();
    await tester.runAsync(() async {
      await precacheImage(
        const AssetImage('assets/images/vehicle_default.png'),
        tester.element(find.byType(MaterialApp)),
      );
    });
    await tester.pump();
    return db;
  }

  testWidgets('dashboard 390 dp golden', (tester) async {
    await withClock(Clock.fixed(DateTime(2025, 1, 29, 14)), () async {
      final db = await openFixture(tester, const Size(390, 844));
      expect(find.text('¡Hola, Carlos!'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('goldens/dashboard_390.png'),
      );
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(milliseconds: 1));
      await tester.runAsync(db.close);
    });
  });

  testWidgets('empty dashboard starts at zero', (tester) async {
    await withClock(Clock.fixed(DateTime(2025, 1, 29, 14)), () async {
      final db = await openFixture(tester, const Size(390, 844), seed: false);
      expect(await db.select(db.moneyEntries).get(), isEmpty);
      expect(find.text('Toyota Corolla'), findsNothing);
      expect(find.text('\$0'), findsWidgets);
      expect(tester.takeException(), isNull);
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('goldens/dashboard_empty_390.png'),
      );
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(milliseconds: 1));
      await tester.runAsync(db.close);
    });
  });

  testWidgets('vehicle 390 dp golden', (tester) async {
    await withClock(Clock.fixed(DateTime(2025, 1, 29, 14)), () async {
      final db = await openFixture(tester, const Size(390, 844));
      await tester.tap(find.text('Vehículo'));
      await tester.pumpAndSettle();
      expect(find.text('Toyota Corolla'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('goldens/vehicle_390.png'),
      );
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(milliseconds: 1));
      await tester.runAsync(db.close);
    });
  });

  testWidgets('main screens have no overflow at 360 dp', (tester) async {
    await withClock(Clock.fixed(DateTime(2025, 1, 29, 14)), () async {
      final db = await openFixture(tester, const Size(360, 800));
      expect(tester.takeException(), isNull);
      await tester.tap(find.text('Vehículo'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(milliseconds: 1));
      await tester.runAsync(db.close);
    });
  });

  testWidgets('main screens have no overflow at 412 dp', (tester) async {
    await withClock(Clock.fixed(DateTime(2025, 1, 29, 14)), () async {
      final db = await openFixture(tester, const Size(412, 915));
      expect(tester.takeException(), isNull);
      await tester.tap(find.text('Vehículo'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(milliseconds: 1));
      await tester.runAsync(db.close);
    });
  });
}
