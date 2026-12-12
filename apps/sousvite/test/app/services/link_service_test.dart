import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:share_plus/share_plus.dart';
import 'package:sousvite/app/services/link_service.dart';

class _MockSharePlus() extends Mock implements SharePlus;

void main() {
  final link = Uri.parse('https://www.seriouseats.com/chili');

  setUpAll(() => registerFallbackValue(ShareParams(text: '')));

  group(PlatformLinkService, () {
    late _MockSharePlus sharePlus;
    late List<Uri> launched;
    late PlatformLinkService service;

    setUp(() {
      sharePlus = _MockSharePlus();
      launched = [];
      service = PlatformLinkService((link) async {
        launched.add(link);
        return true;
      }, sharePlus);
    });

    test('opens a link with the launcher', () async {
      expect(await service.open(link), isTrue);
      expect(launched, [link]);
    });

    test('shares a link with its title, without the email fallback', () async {
      when(() => sharePlus.share(any()))
          .thenAnswer((_) async => ShareResult.unavailable);
      const origin = Rect.fromLTWH(1, 2, 3, 4);

      expect(await service.share(link, title: 'Chili', origin: origin), isTrue);

      final params =
          verify(() => sharePlus.share(captureAny())).captured.single
              as ShareParams;
      expect(params.uri, link);
      expect(params.title, 'Chili');
      expect(params.subject, 'Chili');
      expect(params.sharePositionOrigin, origin);
      expect(params.mailToFallbackEnabled, isFalse);
    });

    test('says so when there is no share sheet', () async {
      when(() => sharePlus.share(any())).thenThrow(Exception('no sheet'));

      expect(await service.share(link, title: 'Chili'), isFalse);
    });
  });

  test('linkServiceProvider uses the platform', () {
    final container = ProviderContainer.test();

    expect(container.read(linkServiceProvider), isA<PlatformLinkService>());
  });
}
