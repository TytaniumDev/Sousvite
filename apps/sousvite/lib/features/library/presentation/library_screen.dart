import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sousvite/features/account/account.dart';
import 'package:sousvite/features/library/application/library_arranging.dart';
import 'package:sousvite/features/library/application/library_filter.dart';
import 'package:sousvite/features/library/application/library_scope.dart';
import 'package:sousvite/features/library/presentation/add_recipe_button.dart';
import 'package:sousvite/features/library/presentation/folder_grid.dart';
import 'package:sousvite/features/library/presentation/library_search_field.dart';
import 'package:sousvite/features/library/presentation/recipe_grid.dart';
import 'package:sousvite/l10n/l10n.dart';

/// The Library tab (PRD 7.1): a search of every recipe, over the folders
/// as tiles. Every recipe belongs in a folder, so the page lists folders
/// (see [LibraryScope]), plus a tile for each recipe in no folder yet; a
/// tile opens its folder's page or its recipe. While searching, matching
/// recipes replace the tiles.
///
/// Press and hold a recipe in no folder to arrange the page and drag it
/// onto a folder ([FolderGrid]). Done or Back stops arranging.
class const LibraryScreen({super.key}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) => PageScaffold(
    title: Text(context.l10n.library_title),
    actions: const [_ArrangeAction()],
    body: const _StopArrangingOnBack(
      child: FadingEdges(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: SignInCalloutCard()),
            SliverToBoxAdapter(child: LibrarySearchField(scope: AllRecipes())),
            _FoldersOrResults(),
            RecipeGridEndSpace(),
          ],
        ),
      ),
    ),
    floatingActionButton: const AddRecipeButton(folderId: null),
  );
}

/// Done while the page is being arranged, else the sync status.
class const _ArrangeAction() extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) =>
      ref.watch(libraryArrangingProvider)
      ? TextButton(
          onPressed: ref.read(libraryArrangingProvider.notifier).stop,
          child: Text(context.l10n.library_doneArranging),
        )
      : const SyncStatusButton();
}

/// Makes Back stop arranging the page rather than leave it.
class const _StopArrangingOnBack({required final Widget child})
    extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) => PopScope(
    canPop: !ref.watch(libraryArrangingProvider),
    onPopInvokedWithResult: (didPop, _) {
      if (!didPop) ref.read(libraryArrangingProvider.notifier).stop();
    },
    child: child,
  );
}

/// The folder tiles, or the recipes matching the search while there is
/// one. Rebuilds only when searching starts or stops. A sliver.
class const _FoldersOrResults() extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) =>
      ref.watch(isSearchingProvider(const AllRecipes()))
      ? const RecipeGrid(scope: AllRecipes())
      : const FolderGrid();
}
