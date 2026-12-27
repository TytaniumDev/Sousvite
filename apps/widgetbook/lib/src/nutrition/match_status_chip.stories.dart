import 'package:design_system/design_system.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sousvite_widgetbook/src/helpers/preview.dart';
import 'package:widgetbook/widgetbook.dart';

part 'match_status_chip.stories.g.dart';

const meta = Meta(MatchStatusChip.new);

const MatchStatusChipDefaults defaults = _Defaults(setup: Preview.fit);

/// The label follows the status, the way the app picks it.
final $Default = _Story(
  args: _Args(
    status: EnumArg(
      MatchStatus.usda,
      values: MatchStatus.values,
      style: const SegmentedSingleArgStyle(),
    ),
    label: Arg.fixed(''),
  ),
  builder: (context, args) =>
      MatchStatusChip(status: args.status, label: labels[args.status]!),
);

final $AllStatuses = _Story(
  name: 'All statuses',
  args: _Args.fixed(label: labels[MatchStatus.usda]!),
  setup: (context, child, args) => Preview(
    maxWidth: null,
    child: Wrap(
      spacing: AppSpacing.space2,
      runSpacing: AppSpacing.space2,
      children: [
        child,
        for (final MapEntry(key: status, value: label) in labels.entries.skip(
          1,
        ))
          MatchStatusChip(status: status, label: label),
      ],
    ),
  ),
);

/// The English label for each status.
const Map<MatchStatus, String> labels = {
  MatchStatus.usda: 'USDA',
  MatchStatus.openFoodFacts: 'Open Food Facts',
  MatchStatus.edited: 'Edited',
  MatchStatus.notMatched: 'Not matched',
};
