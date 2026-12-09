import 'package:measuring/measuring.dart';
import 'package:test/test.dart';

/// The sentence of each timer found in [text].
List<String?> _sentences(String text) => [
  for (final timer in findTimers(text)) timerSentence(text, timer),
];

void main() {
  group('timerSentence', () {
    test('gives the sentence each timer is in', () {
      expect(
        _sentences('Simmer for 2 minutes. Add the garlic and cook 30 seconds.'),
        ['Simmer for 2 minutes.', 'Add the garlic and cook 30 seconds.'],
      );
    });

    test('keeps a timer in the middle of a sentence whole', () {
      expect(
        _sentences(
          'Heat the oil. Cook, stirring, until golden, about 8 minutes, '
          'then season! Serve.',
        ),
        ['Cook, stirring, until golden, about 8 minutes, then season!'],
      );
    });

    test('does not split at a decimal point', () {
      expect(_sentences('Bake 1.5 hours until set.'), [
        'Bake 1.5 hours until set.',
      ]);
    });

    test('ends at a semicolon or a line break', () {
      expect(_sentences('Rest 5 minutes; slice.\nChill 1 hour'), [
        'Rest 5 minutes;',
        'Chill 1 hour',
      ]);
    });

    test('a sentence without a full stop runs to the end', () {
      expect(_sentences('Bake for 20 minutes'), ['Bake for 20 minutes']);
    });

    test('is null when the sentence is only the time', () {
      expect(_sentences('20 minutes.'), [null]);
      expect(_sentences('Stir. 20 minutes'), [null]);
    });
  });
}
