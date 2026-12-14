import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:sousvite/app/providers/bundled_foods.dart';
import 'package:sousvite/app/providers/sqlite/open_bundled_foods.dart';
import 'package:sqlite3/sqlite3.dart';

void main() {
  late Uint8List bytes;

  setUpAll(() => bytes = File(bundledFoodsAsset).readAsBytesSync());

  test('opens the bundled foods read-only', () async {
    final foods = await openBundledFoods(bytes);
    addTearDown(foods.close);

    expect(foods.all(), isNotEmpty);
    expect(
      () => foods.database.execute('DELETE FROM foods'),
      throwsA(isA<SqliteException>()),
    );
  });

  // A database read through the in-memory file system calls back into Dart
  // when the Dart VM closes it as the app quits, which aborts the app
  // (Sentry SOUSVITE-7). A file on disk closes in SQLite alone.
  test('reads a file on disk, not an in-memory file system', () async {
    final foods = await openBundledFoods(bytes);
    addTearDown(foods.close);

    final file = foods.database.select('PRAGMA database_list').first['file'];
    expect(
      File(file as String).resolveSymbolicLinksSync(),
      File('${Directory.systemTemp.path}/usda_foods.sqlite')
          .resolveSymbolicLinksSync(),
    );
  });

  test('opens again while an earlier copy is still open', () async {
    final first = await openBundledFoods(bytes);
    addTearDown(first.close);
    final second = await openBundledFoods(bytes);
    addTearDown(second.close);

    expect(first.all(), second.all());
  });
}
