import 'package:design_system/src/widgets/amount_spans.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('amountSpans', () {
    const style = TextStyle(fontSize: 16, height: 1.5);

    List<String?> texts(List<InlineSpan> spans) => [
      for (final span in spans) (span as TextSpan).text,
    ];

    test('keeps an amount without a fraction in one span', () {
      final spans = amountSpans('2 Tbsp', style: style);

      expect(texts(spans), ['2 Tbsp']);
      expect(spans.single.style, isNull);
    });

    test('draws each fraction glyph larger, keeping the line height', () {
      final spans = amountSpans('1 ¼–1 ⅓ cups', style: style);

      expect(texts(spans), ['1 ', '¼', '–1 ', '⅓', ' cups']);
      final fraction = spans[1].style!;
      expect(fraction.fontSize, 16 * fractionScale);
      expect(fraction.fontSize! * fraction.height!, 16 * 1.5);
      expect(spans[3].style, fraction);
      expect(spans[0].style, isNull);
    });

    test('leaves the line height alone when the style has none', () {
      final spans = amountSpans('½', style: const TextStyle(fontSize: 16));

      expect(texts(spans), ['½']);
      expect(spans.single.style!.height, isNull);
    });

    test('keeps one span when the style has no size to scale', () {
      final spans = amountSpans('¾ cup', style: const TextStyle());

      expect(texts(spans), ['¾ cup']);
    });

    test('reads the spoken label once for the whole amount', () {
      final spans = amountSpans(
        '1 ½ cups',
        style: style,
        semanticsLabel: 'one and a half cups',
      );

      expect(
        [for (final span in spans) (span as TextSpan).semanticsLabel],
        ['one and a half cups', '', ''],
      );
      expect(
        (amountSpans('2', style: style, semanticsLabel: 'two').single
                as TextSpan)
            .semanticsLabel,
        'two',
      );
    });
  });
}
