import 'package:design_system/design_system.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sousvite_widgetbook/src/helpers/preview.dart';
import 'package:widgetbook/widgetbook.dart';

part 'sync_status_icon.stories.g.dart';

const meta = Meta(SyncStatusIcon.new);

const SyncStatusIconDefaults defaults = _Defaults(setup: Preview.fit);

/// The label follows the status, the way the app picks it.
final $Default = _Story(
  args: _Args(
    status: EnumArg(
      SyncIconStatus.synced,
      values: SyncIconStatus.values,
      style: const SegmentedSingleArgStyle(),
    ),
    label: Arg.fixed(''),
  ),
  builder: (context, args) =>
      SyncStatusIcon(status: args.status, label: labels[args.status]!),
);

/// In the app bar, the icon opens the sync details.
final $Tappable = _Story(
  args: _Args.fixed(
    status: SyncIconStatus.error,
    label: labels[SyncIconStatus.error]!,
    onTap: () {},
  ),
);

/// The English label for each status.
const Map<SyncIconStatus, String> labels = {
  SyncIconStatus.synced: 'Synced',
  SyncIconStatus.syncing: 'Syncing',
  SyncIconStatus.offline: 'Offline. Changes sync when you reconnect',
  SyncIconStatus.error: 'Sync failed',
};
