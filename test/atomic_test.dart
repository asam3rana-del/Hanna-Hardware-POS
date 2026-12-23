import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'package:ah_developer_kiryana_store/db/app_database.dart';
import 'package:ah_developer_kiryana_store/db/hardware_repository.dart';
import 'package:ah_developer_kiryana_store/models/hardware.dart';
import 'package:ah_developer_kiryana_store/services/session.dart';

/// Beech mein ghalti (light jana, app band, disk bhari): kuch bhi adhoora na bache. Ghalti asal database mein
/// TRIGGER se dali jati hai aur har table pehle / baad mein lafz ba lafz milai jati hai.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  sqfliteFfiInit();
  databaseFactory = databaseFactoryFfiNoIsolate;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await AppDatabase.instance.close();
    await databaseFactory.setDatabasesPath((await Directory.systemTemp.createTemp('atomic_')).path);
    Session.username = 'malik';
    Session.role = 'admin';
  });

  tearDown(() {
    Session.username = null;
    Session.role = 'cashier';
  });

  Future<Map<String, String>> snapshot() async {
    final db = await AppDatabase.instance.database;
    final tables = await db.rawQuery("SELECT name FROM sqlite_master WHERE type='table' AND name NOT LIKE 'sqlite_%' ORDER BY name");
    return {for (final t in tables) '${t['name']}': '${await db.rawQuery('SELECT * FROM "${t['name']}" ORDER BY rowid')}'};
  }

  Future<void> failOn(String when) async => (await AppDatabase.instance.database)
      .execute("CREATE TEMP TRIGGER boom BEFORE INSERT ON $when BEGIN SELECT RAISE(ABORT, 'boom'); END");
  Future<void> heal() async => (await AppDatabase.instance.database).execute('DROP TRIGGER boom');

  test('hardware: naya item aur naam badalna adhoora nahi hota', () async {
    final hw = HardwareRepository.instance;
    const d = HwItemDraft(item: 'Pipe', sizes: [HwSizeDraft(size: '1', retail: 10, opening: 5), HwSizeDraft(size: '2', retail: 20, opening: 5)]);
    final empty = await snapshot();
    await failOn('products WHEN NEW.salePrice = 20');
    await expectLater(hw.create(d), throwsA(isA<DatabaseException>()));
    expect(await snapshot(), empty);
    await heal();
    expect(await hw.create(d), 2);
    final before = await snapshot();
    await failOn('products WHEN NEW.salePrice = 20');
    await expectLater(hw.rename((await hw.items()).single, item: 'Naya', group: HwGroup.sanitary), throwsA(isA<DatabaseException>()));
    expect(await snapshot(), before);
  });
}
