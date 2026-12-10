import 'package:drift/native.dart';

import 'nova_database.dart';
import 'visual_fixture.dart';

Future<NovaDatabase> createVisualFixtureDatabase() async {
  final database = NovaDatabase.forTesting(NativeDatabase.memory());
  await seedVisualFixture(database);
  return database;
}
