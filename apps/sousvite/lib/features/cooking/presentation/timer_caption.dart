import 'package:sousvite/l10n/l10n.dart';

/// Which timer this is, for a timer seen away from its step: "Step 2 ·
/// Add the garlic and cook 30 seconds.", or "Step 2" when the sentence is
/// only the time. Null when neither is known.
String? timerCaption(
  AppLocalizations l10n, {
  required int? stepNumber,
  required String? sentence,
}) => switch ((stepNumber, sentence)) {
  (null, _) => sentence,
  (final number?, null) => l10n.cooking_timerStep(number),
  (final number?, final sentence?) => l10n.cooking_timerCaption(
    number,
    sentence,
  ),
};
