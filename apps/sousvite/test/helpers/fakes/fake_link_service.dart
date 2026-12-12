import 'package:material_ui/material_ui.dart';
import 'package:sousvite/app/services/link_service.dart';

/// A [LinkService] that records what it was asked to open and share.
class FakeLinkService() implements LinkService {
  /// Whether opening a link works.
  bool canOpen = true;

  /// Whether there is a share sheet.
  bool canShare = true;

  /// Every link opened, in order.
  final List<Uri> opened = [];

  /// Every link shared with its title and origin, in order.
  final List<({Uri link, String title, Rect? origin})> shared = [];

  @override
  Future<bool> open(Uri link) async {
    opened.add(link);
    return canOpen;
  }

  @override
  Future<bool> share(Uri link, {required String title, Rect? origin}) async {
    shared.add((link: link, title: title, origin: origin));
    return canShare;
  }
}
