import 'dart:io';
import 'dart:typed_data';

import 'package:data/data.dart';
import 'package:sqlite3/sqlite3.dart';

/// Opens the bundled USDA foods from the asset's [bytes], as a read-only file
/// in the temporary directory, with the platform's SQLite.
///
/// Native SQLite doesn't read the bytes through `sqlite3`'s in-memory file
/// system the way the web does. That file system calls back into Dart, and
/// when the app quits, the Dart VM closes every database still open from a
/// native finalizer, where calling Dart aborts the app (Sentry SOUSVITE-7).
/// A file on disk closes in SQLite alone.
Future<BundledFoods> openBundledFoods(Uint8List bytes) async {
  final path = '${Directory.systemTemp.path}/usda_foods.sqlite';
  // Written elsewhere and moved into place, so a connection that still has
  // the old file open keeps reading it, and a partial file is never opened.
  // Synchronous, like copying the bytes into memory was: it takes a few
  // milliseconds, and widget tests' fake clock never finishes async I/O.
  final staging = Directory.systemTemp.createTempSync('usda_foods');
  try {
    File('${staging.path}/usda_foods.sqlite')
      ..writeAsBytesSync(bytes, flush: true)
      ..renameSync(path);
  } finally {
    staging.deleteSync(recursive: true);
  }
  return BundledFoods(sqlite3.open(path, mode: OpenMode.readOnly));
}
