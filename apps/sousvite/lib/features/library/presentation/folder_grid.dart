import 'package:design_system/design_system.dart';
import 'package:domain/domain.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sousvite/features/library/application/folders.dart';
import 'package:sousvite/features/library/application/library_arranging.dart';
import 'package:sousvite/features/library/application/library_recipes.dart';
import 'package:sousvite/features/library/application/library_scope.dart';
import 'package:sousvite/features/library/library_routes.dart';
import 'package:sousvite/features/library/presentation/folder_name_dialog.dart';
import 'package:sousvite/features/library/presentation/folder_tile.dart';
import 'package:sousvite/features/library/presentation/scope_title.dart';
import 'package:sousvite/features/library/presentation/slide_on_move.dart';
import 'package:sousvite/features/library/presentation/sliver_card_rows.dart';
import 'package:sousvite/features/library/presentation/tile_drop_target.dart';
import 'package:sousvite/features/library/presentation/unsorted_recipe_tile.dart';
import 'package:sousvite/features/library/presentation/wiggle.dart';
import 'package:sousvite/l10n/l10n.dart';
import 'package:sousvite/shared/photos/photos.dart';

/// The library's main grid: a tile for each recipe in no folder, then
/// each folder, then a tile that makes a new folder. A sliver.
///
/// Press and hold a recipe's tile to drag it onto a folder, or onto New
/// folder, and file it there (see [UnsortedRecipeTile]). Meanwhile the
/// page is being arranged: every tile wiggles, and arranging stops once no
/// recipe is left to file. When a tile goes, the ones after it slide into
/// place.
///
/// The grid rebuilds only when folders are added, removed, or reordered,
/// or when a recipe is filed or comes back unfiled; each tile watches its
/// own folder or recipe.
class const FolderGrid({super.key}) extends ConsumerStatefulWidget {
  /// The narrowest a tile gets before a row holds one fewer. Three fit
  /// across a phone.
  static const double minTileWidth = 100;

  @override
  ConsumerState<FolderGrid> createState() => _FolderGridState();
}

class _FolderGridState() extends ConsumerState<FolderGrid> {
  /// Each tile's key, kept while the tile is in the grid, so a tile that
  /// moves to another row is moved with its state instead of built anew,
  /// and slides there.
  final _keys = <_GridItem, GlobalKey>{};

  GlobalKey _keyFor(_GridItem item) =>
      _keys.putIfAbsent(item, () => GlobalKey(debugLabel: '$item'));

  Future<void> _fileIn(FolderId folderId, DraggedRecipe recipe) => ref
      .read(folderEditorProvider.notifier)
      .setRecipeInFolder(folderId, recipe.recipeId, inFolder: true);

  Future<void> _fileInNewFolder(DraggedRecipe recipe) async {
    final name = await showFolderNameDialog(
      context,
      title: context.l10n.library_newFolder,
      confirmLabel: context.l10n.library_createFolder,
    );
    if (name == null || !mounted) return;
    final folderId = await ref.read(folderEditorProvider.notifier).create(name);
    if (!mounted) return;
    await _fileIn(folderId, recipe);
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(unsortedRecipeIdsProvider, (_, ids) {
      if (ids != null && ids.isEmpty) {
        ref.read(libraryArrangingProvider.notifier).stop();
      }
    });
    final folderIds = ref.watch(folderIdsProvider);
    final unsortedIds = ref.watch(unsortedRecipeIdsProvider);
    if (folderIds == null || unsortedIds == null) {
      return const SliverToBoxAdapter();
    }
    final items = <_GridItem>[
      for (final id in unsortedIds) _GridItem.recipe(id),
      for (final id in folderIds) _GridItem.folder(id),
      const _GridItem.newFolder(),
    ];
    _keys.removeWhere((item, _) => !items.contains(item));
    return SliverCardRows(
      itemCount: items.length,
      minItemWidth: FolderGrid.minTileWidth,
      // Tiles pad themselves inside their ink, so the grid adds no gap, and
      // the sides give back the tiles' inset to line the photos up with the
      // search field.
      gap: 0,
      sidePadding: AppSpacing.space4 - FolderTile.inset,
      itemBuilder: (context, index) {
        final item = items[index];
        return SlideOnMove(
          key: _keyFor(item),
          child: switch (item) {
            _GridItem(kind: .recipe) => UnsortedRecipeTile(
              key: ValueKey(item.id),
              recipeId: RecipeId(item.id),
            ),
            _GridItem(kind: .folder) => _ArrangeWiggle(
              item: item,
              child: TileDropTarget(
                onDrop: (recipe) => _fileIn(FolderId(item.id), recipe),
                child: LibraryFolderTile(
                  key: ValueKey<LibraryScope>(FolderRecipes(FolderId(item.id))),
                  scope: FolderRecipes(FolderId(item.id)),
                ),
              ),
            ),
            _GridItem(kind: .newFolder) => _ArrangeWiggle(
              item: item,
              child: TileDropTarget(
                onDrop: _fileInNewFolder,
                child: const _NewFolderTile(),
              ),
            ),
          },
        );
      },
    );
  }
}

/// What a tile in the grid shows: a recipe, a folder, or New folder.
enum _TileKind() {
  recipe,
  folder,
  newFolder,
}

/// One tile in the grid, by what it shows and its id. Recipe and folder
/// ids are both strings underneath, so the kind tells them apart.
@immutable
class const _GridItem(
  /// What the tile shows.
  final _TileKind kind,

  /// The recipe or folder id, or empty for New folder.
  final String id,
) {
  new recipe(RecipeId id) : this(.recipe, id.value);
  new folder(FolderId id) : this(.folder, id.value);
  const new newFolder() : this(.newFolder, '');

  @override
  bool operator ==(Object other) =>
      other is _GridItem && other.kind == kind && other.id == id;

  @override
  int get hashCode => Object.hash(kind, id);

  @override
  String toString() => '${kind.name} $id';
}

/// Wiggles a tile while the page is being arranged. Rebuilds only when
/// arranging starts or stops.
class const _ArrangeWiggle({
  required final _GridItem item,
  required final Widget child,
}) extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) => Wiggle(
    active: ref.watch(libraryArrangingProvider),
    phase: (item.hashCode % 100) / 100,
    child: child,
  );
}

/// One folder's tile, or the unsorted tile. Watches only the name, recipe
/// count, and cover photos. Tap opens the folder, or stops arranging the
/// page.
class const LibraryFolderTile({
  /// The folder, or [UnsortedRecipes].
  required final LibraryScope scope,
  super.key,
}) extends ConsumerWidget {
  /// Decodes photos only as wide as a collage needs, in pixels.
  static const int _photoCacheWidth = 400;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final count = ref.watch(scopeRecipeCountProvider(scope));
    final photoRefs = ref.watch(coverPhotosProvider(scope));
    final photos = ref.watch(recipePhotosProvider);
    return FolderTile(
      title: watchScopeTitle(context, ref, scope),
      subtitle: count == null ? null : context.l10n.library_recipeCount(count),
      images: [
        for (final photoRef in photoRefs)
          ResizeImage.resizeIfNeeded(
            _photoCacheWidth,
            null,
            photos.imageFor(photoRef),
          ),
      ],
      placeholderIcon: scope is UnsortedRecipes
          ? Symbols.inbox_rounded
          : Symbols.folder_rounded,
      onTap: () {
        if (ref.read(libraryArrangingProvider)) {
          ref.read(libraryArrangingProvider.notifier).stop();
        } else {
          context.go(LibraryRoutes.location(scope));
        }
      },
    );
  }
}

/// Asks for a name and makes a folder with it, or stops arranging the
/// page.
class const _NewFolderTile() extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) => FolderTile(
    title: context.l10n.library_newFolder,
    images: const [],
    placeholderIcon: Symbols.create_new_folder_rounded,
    onTap: () async {
      if (ref.read(libraryArrangingProvider)) {
        ref.read(libraryArrangingProvider.notifier).stop();
        return;
      }
      final name = await showFolderNameDialog(
        context,
        title: context.l10n.library_newFolder,
        confirmLabel: context.l10n.library_createFolder,
      );
      if (name == null) return;
      await ref.read(folderEditorProvider.notifier).create(name);
    },
  );
}
