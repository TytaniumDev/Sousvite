import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'library_arranging.g.dart';

/// Whether the library's main page is being arranged, like a phone's home
/// screen after a press and hold: the tiles wiggle, and a recipe in no
/// folder can be dragged onto a folder to file it.
///
/// Belongs to the page: it resets once nothing watches it.
@riverpod
class LibraryArranging() extends _$LibraryArranging {
  @override
  bool build() => false;

  /// Starts arranging. Does nothing while already arranging.
  void start() => state = true;

  /// Stops arranging, and the tiles settle.
  void stop() => state = false;
}
