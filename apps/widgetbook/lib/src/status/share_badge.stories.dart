import 'package:design_system/design_system.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sousvite_widgetbook/src/helpers/preview.dart';
import 'package:widgetbook/widgetbook.dart';

part 'share_badge.stories.g.dart';

const meta = Meta(ShareBadge.new);

const ShareBadgeDefaults defaults = _Defaults(setup: Preview.fit);

final $Joint = _Story(
  args: _Args(
    kind: EnumArg(ShareBadgeKind.joint, values: ShareBadgeKind.values),
    label: StringArg('Shared'),
  ),
);

final $Copy = _Story(
  args: _Args(
    kind: EnumArg(ShareBadgeKind.copy, values: ShareBadgeKind.values),
    label: StringArg('Copy'),
  ),
);
