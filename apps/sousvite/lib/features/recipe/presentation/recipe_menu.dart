import 'package:domain/domain.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sousvite/app/services/link_service.dart';
import 'package:sousvite/features/editor/editor.dart';
import 'package:sousvite/features/experiments/experiments.dart';
import 'package:sousvite/features/library/library.dart';
import 'package:sousvite/features/recipe/application/recipe_data.dart';
import 'package:sousvite/features/recipe/application/recipe_source.dart';
import 'package:sousvite/features/sharing/sharing.dart';
import 'package:sousvite/l10n/l10n.dart';

/// The recipe's other actions: edit, folders, experiments, share, and
/// share the original page when the recipe has its link
/// (DESIGN_SYSTEM.md §10.1).
class const RecipeMenu({
  /// The recipe these actions apply to.
  required final RecipeId recipeId,
  super.key,
}) extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final sourceLink = ref.watch(
      recipeSourceProvider(recipeId).select((source) => source?.link),
    );
    return MenuAnchor(
      menuChildren: [
        MenuItemButton(
          leadingIcon: const Icon(Symbols.edit_rounded),
          onPressed: () => context.push(EditorRoutes.location(recipeId)),
          child: Text(l10n.recipe_edit),
        ),
        MenuItemButton(
          leadingIcon: const Icon(Symbols.folder_rounded),
          onPressed: () => showRecipeFoldersSheet(context, recipeId),
          child: Text(l10n.recipe_folders),
        ),
        MenuItemButton(
          leadingIcon: const Icon(Symbols.science_rounded),
          onPressed: () => context.push(ExperimentsRoutes.location(recipeId)),
          child: Text(l10n.recipe_experiment),
        ),
        MenuItemButton(
          leadingIcon: const Icon(Symbols.share_rounded),
          onPressed: () => context.push(SharingRoutes.location(recipeId)),
          child: Text(l10n.recipe_share),
        ),
        if (sourceLink != null)
          MenuItemButton(
            leadingIcon: const Icon(Symbols.link_rounded),
            onPressed: () => _shareSource(context, ref, recipeId, sourceLink),
            child: Text(l10n.recipe_shareSource),
          ),
      ],
      builder: (context, controller, _) => IconButton(
        tooltip: l10n.recipe_moreOptions,
        icon: const Icon(Symbols.more_vert_rounded),
        onPressed: () =>
            controller.isOpen ? controller.close() : controller.open(),
      ),
    );
  }
}

/// Offers [link], the original page of the recipe [recipeId], in the
/// share sheet, pointing at the menu's button on an
/// iPad. Without a share sheet, as in a desktop browser, it copies the
/// link instead.
Future<void> _shareSource(
  BuildContext context,
  WidgetRef ref,
  RecipeId recipeId,
  Uri link,
) async {
  final messenger = ScaffoldMessenger.of(context);
  final copied = context.l10n.recipe_sourceLinkCopied;
  final box = context.findRenderObject() as RenderBox?;
  final origin = box == null ? null : box.localToGlobal(Offset.zero) & box.size;
  final title = ref.read(recipeProvider(recipeId)).value?.title ?? '';
  if (await ref
      .read(linkServiceProvider)
      .share(link, title: title, origin: origin)) {
    return;
  }
  await Clipboard.setData(ClipboardData(text: link.toString()));
  messenger.showSnackBar(SnackBar(content: Text(copied)));
}
