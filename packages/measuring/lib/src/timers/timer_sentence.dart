import 'package:measuring/src/timers/step_timer.dart';

/// The sentence of a step's [text] that [timer] is in, trimmed, so two
/// timers in one recipe can be told apart: "Add the garlic and cook 30
/// seconds." for the "30 seconds" in "Simmer 2 minutes. Add the garlic and
/// cook 30 seconds."
///
/// A sentence ends at `.`, `!`, `?`, `;`, or a line break, but not at a
/// decimal point ("1.5 hours"). Null when the sentence is only the time
/// itself, since it would say nothing the timer doesn't.
String? timerSentence(String text, StepTimer timer) {
  var start = timer.start;
  while (start > 0 && !_endsSentence(text, start - 1)) {
    start--;
  }
  var end = timer.end;
  while (end < text.length && !_endsSentence(text, end)) {
    end++;
  }
  if (end < text.length && text[end] != '\n') end++;
  final sentence = text.substring(start, end).trim();
  final bare = sentence.replaceAll(_trailingStop, '');
  return bare == timer.text ? null : sentence;
}

final _trailingStop = RegExp(r'[.!?;]$');

/// Whether the character at [index] ends a sentence.
bool _endsSentence(String text, int index) {
  final char = text[index];
  if (char == '\n') return true;
  if (!'.!?;'.contains(char)) return false;
  // "1.5": a point between digits is a decimal, not a full stop.
  final next = index + 1 < text.length ? text[index + 1] : ' ';
  return !_digit.hasMatch(next);
}

final _digit = RegExp(r'\d');
