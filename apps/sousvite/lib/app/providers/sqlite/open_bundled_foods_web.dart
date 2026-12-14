// coverage:ignore-file
// Runs only in the browser; widget tests run on the Dart VM.

import 'dart:typed_data';

import 'package:data/data.dart';
import 'package:sousvite/app/providers/sqlite/web_file_uri.dart';
import 'package:sqlite3/wasm.dart';

/// Opens the bundled USDA foods from the asset's [bytes] in SQLite in
/// WebAssembly, from the same `web/sqlite3.wasm` Drift uses.
///
/// The web has no file to open, so the bytes are read through an in-memory
/// file system.
Future<BundledFoods> openBundledFoods(Uint8List bytes) async =>
    BundledFoods.fromBytes(
      await WasmSqlite3.loadFromUrl(webFileUri('sqlite3.wasm')),
      bytes,
    );
