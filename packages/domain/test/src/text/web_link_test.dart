import 'package:domain/domain.dart';
import 'package:test/test.dart';

void main() {
  group('parseWebLink', () {
    test('reads http and https links', () {
      expect(
        parseWebLink('https://www.seriouseats.com/chili'),
        Uri.parse('https://www.seriouseats.com/chili'),
      );
      expect(
        parseWebLink('http://example.com'),
        Uri.parse('http://example.com'),
      );
    });

    test('trims space around the link', () {
      expect(
        parseWebLink('  https://example.com/soup \n'),
        Uri.parse('https://example.com/soup'),
      );
    });

    test('adds https to a bare address', () {
      expect(
        parseWebLink('seriouseats.com/chili'),
        Uri.parse('https://seriouseats.com/chili'),
      );
      expect(
        parseWebLink('WWW.Example.COM'),
        Uri.parse('https://www.example.com'),
      );
    });

    test('keeps a link with spaces in its path when it has a scheme', () {
      final link = parseWebLink(
        'https://example.com/burrito-bowl- (meal prep)',
      );
      expect(link?.host, 'example.com');
      expect(link?.path, '/burrito-bowl-%20(meal%20prep)');
    });

    test('is null for text that is not a web link', () {
      expect(parseWebLink(''), isNull);
      expect(parseWebLink('   '), isNull);
      expect(parseWebLink('notes'), isNull);
      expect(parseWebLink('1.5'), isNull);
      expect(parseWebLink('1.5 cups flour'), isNull);
      expect(parseWebLink('see example.com'), isNull);
      expect(parseWebLink('localhost'), isNull);
      expect(parseWebLink('ftp://example.com/file'), isNull);
      expect(parseWebLink('mailto:cook@example.com'), isNull);
      expect(parseWebLink('https://'), isNull);
      expect(parseWebLink('http://[::1'), isNull);
    });
  });

  group('webLinkSite', () {
    test('is the host without www', () {
      expect(
        webLinkSite(Uri.parse('https://www.seriouseats.com/x')),
        'seriouseats.com',
      );
      expect(
        webLinkSite(Uri.parse('https://cooking.nytimes.com/x')),
        'cooking.nytimes.com',
      );
    });
  });
}
