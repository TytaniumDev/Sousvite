import 'package:material_ui/material_ui.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

part 'link_service.g.dart';

/// Opens web links outside the app and hands them to the system share
/// sheet, such as a recipe's original page.
abstract interface class LinkService() {
  /// Opens [link] in the browser. False when nothing could open it.
  Future<bool> open(Uri link);

  /// Offers [link] in the system share sheet, titled [title]. On an iPad
  /// the sheet points at [origin], in global coordinates. False when there
  /// is no share sheet, as in a desktop browser.
  Future<bool> share(Uri link, {required String title, Rect? origin});
}

/// Opens a link, like `url_launcher`'s `launchUrl`.
typedef LaunchLink = Future<bool> Function(Uri link);

/// Opens links with `url_launcher` and shares them with `share_plus`.
class const PlatformLinkService(
  /// Opens a link in the browser.
  final LaunchLink _launch,

  /// The share sheet. [SharePlus.instance] in the app.
  final SharePlus _sharePlus,
) implements LinkService {
  @override
  Future<bool> open(Uri link) => _launch(link);

  @override
  Future<bool> share(Uri link, {required String title, Rect? origin}) async {
    try {
      await _sharePlus.share(
        ShareParams(
          uri: link,
          title: title,
          subject: title,
          sharePositionOrigin: origin,
          // Without a share sheet, a browser would open an email instead;
          // the caller copies the link then.
          mailToFallbackEnabled: false,
        ),
      );
      return true;
    } on Exception {
      return false;
    }
  }
}

@Riverpod(keepAlive: true)
LinkService linkService(Ref ref) => PlatformLinkService(
  (link) => launchUrl(link, mode: LaunchMode.externalApplication),
  SharePlus.instance,
);
