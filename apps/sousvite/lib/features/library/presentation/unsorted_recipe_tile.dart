import 'dart:async';

import 'package:domain/domain.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sousvite/features/library/application/library_arranging.dart';
import 'package:sousvite/features/library/presentation/folder_tile.dart';
import 'package:sousvite/features/library/presentation/recipe_folders_sheet.dart';
import 'package:sousvite/features/library/presentation/tile_flight.dart';
import 'package:sousvite/features/library/presentation/wiggle.dart';
import 'package:sousvite/features/recipe/recipe.dart';
import 'package:sousvite/l10n/l10n.dart';
import 'package:sousvite/shared/photos/photos.dart';

/// A recipe in no folder, picked up from the library's main page.
///
/// What a [DragTarget] gets when the recipe is dropped on it. The target
/// flies the recipe in with [flyInto], files it, then calls [putBack],
/// which shows the tile in the grid again if the recipe is still in no
/// folder.
@immutable
class const DraggedRecipe({
  /// The recipe being dragged.
  required final RecipeId recipeId,

  /// Flies the tile from where it was dropped, its top left corner at
  /// the drop offset, into the point the callback gives, shrinking and fading
  /// as it goes. Completes when it is gone.
  required final Future<void> Function(
    Offset dropOffset,
    Offset Function() toCenter,
  )
  flyInto,

  /// Shows the tile in the grid again.
  required final VoidCallback putBack,
});

/// A recipe in no folder, as a tile on the library's main page beside the
/// folders. Watches only the recipe's name and photo.
///
/// Tap opens the recipe. Press and hold lifts it and starts arranging the
/// page; drop it on a folder to file it there, or anywhere else and it
/// flies back. While arranging it wiggles, a shorter hold picks it up,
/// and a tap stops arranging. A screen reader gets a "Move to a folder"
/// action that opens the folders sheet instead.
class const UnsortedRecipeTile({
  /// The recipe this tile shows.
  required final RecipeId recipeId,
  super.key,
}) extends ConsumerStatefulWidget {
  /// How long a press lasts before it picks the tile up while arranging.
  /// Long enough that a quick swipe still scrolls the page.
  static const Duration arrangingDelay = Duration(milliseconds: 150);

  /// How much of its size a tile shrinks to as it flies into a folder.
  static const double flyIntoScale = 0.2;

  /// How fast the page scrolls when a tile is dragged to its edge, as
  /// Flutter's reorderable lists do.
  static const double autoScrollSpeed = 50;

  @override
  ConsumerState<UnsortedRecipeTile> createState() => _UnsortedRecipeTileState();
}

class _UnsortedRecipeTileState() extends ConsumerState<UnsortedRecipeTile> {
  /// Decodes photos only as wide as a tile needs, in pixels.
  static const int _photoCacheWidth = 400;

  /// Whether the tile is away from the grid: held, or flying.
  bool _away = false;

  /// The tile's size in the grid when it was picked up, for the finger
  /// and the flights to carry it at.
  Size _heldSize = Size.zero;

  EdgeDraggingAutoScroller? _autoScroller;
  Rect _dragRect = Rect.zero;

  RecipeId get _recipeId => widget.recipeId;

  Offset _center() {
    final box = context.findRenderObject();
    return box is RenderBox && box.attached
        ? box.localToGlobal(box.size.center(Offset.zero))
        : _dragRect.center;
  }

  void _setAway({required bool away}) {
    if (mounted && _away != away) setState(() => _away = away);
  }

  void _onTap() {
    final arranging = ref.read(libraryArrangingProvider.notifier);
    if (ref.read(libraryArrangingProvider)) {
      arranging.stop();
    } else {
      unawaited(context.push(RecipeRoutes.location(_recipeId)));
    }
  }

  void _onDragStarted() {
    _heldSize = context.size ?? Size.zero;
    _setAway(away: true);
    ref.read(libraryArrangingProvider.notifier).start();
    final scrollable = Scrollable.maybeOf(context);
    _autoScroller = scrollable == null
        ? null
        : EdgeDraggingAutoScroller(
            scrollable,
            velocityScalar: UnsortedRecipeTile.autoScrollSpeed,
            onScrollViewScrolled: () =>
                _autoScroller?.startAutoScrollIfNecessary(_dragRect),
          );
  }

  void _onDragUpdate(DragUpdateDetails details) {
    _dragRect = Rect.fromCenter(
      center: details.globalPosition,
      width: _heldSize.width,
      height: _heldSize.height,
    );
    _autoScroller?.startAutoScrollIfNecessary(_dragRect);
  }

  Future<void> _onDragEnd(DraggableDetails details) async {
    _autoScroller?.stopAutoScroll();
    _autoScroller = null;
    if (details.wasAccepted || !mounted) return;
    // Dropped where nothing takes it: it flies home and settles.
    await flyTile(
      context,
      from: details.offset & _heldSize,
      toCenter: _center,
      builder: (context, progress) =>
          LiftedTile(lift: 1 - progress, child: _tile()),
    );
    _setAway(away: false);
  }

  Future<void> _flyInto(Offset dropOffset, Offset Function() toCenter) async {
    if (!mounted) return;
    unawaited(HapticFeedback.lightImpact());
    await flyTile(
      context,
      from: dropOffset & _heldSize,
      toCenter: toCenter,
      endScale: UnsortedRecipeTile.flyIntoScale,
      builder: (context, progress) => Opacity(
        opacity: 1 - Curves.easeIn.transform(progress.clamp(0, 1)),
        child: LiftedTile(lift: 1, child: _tile()),
      ),
    );
  }

  /// The tile as it looks in the grid, for the grid, the finger, and the
  /// flights. Reads what it shows when built.
  Widget _tile() => _TileFace(recipeId: _recipeId, onTap: _onTap);

  @override
  Widget build(BuildContext context) {
    final arranging = ref.watch(libraryArrangingProvider);
    return Semantics(
      customSemanticsActions: {
        CustomSemanticsAction(label: context.l10n.library_moveToFolder): () =>
            showRecipeFoldersSheet(context, _recipeId),
      },
      child: LongPressDraggable<DraggedRecipe>(
        data: DraggedRecipe(
          recipeId: _recipeId,
          flyInto: _flyInto,
          putBack: () => _setAway(away: false),
        ),
        delay: arranging
            ? UnsortedRecipeTile.arrangingDelay
            : kLongPressTimeout,
        // Built when the drag starts, once the grid has set the tile's width.
        feedback: Builder(
          builder: (_) => SizedBox(
            width: _heldSize.width,
            child: LiftIn(child: _tile()),
          ),
        ),
        onDragStarted: _onDragStarted,
        onDragUpdate: _onDragUpdate,
        onDragEnd: _onDragEnd,
        child: Visibility.maintain(
          visible: !_away,
          child: Wiggle(
            active: arranging,
            phase: (_recipeId.hashCode % 100) / 100,
            child: _tile(),
          ),
        ),
      ),
    );
  }
}

/// What the tile shows: the recipe's photo and name, and that it is in no
/// folder. Watches only the name and photo; shows nothing until the recipe
/// has loaded.
class const _TileFace({
  required final RecipeId recipeId,
  required final VoidCallback onTap,
}) extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final face = ref.watch(
      recipeProvider(recipeId).select(
        (recipe) => recipe.value == null
            ? null
            : (title: recipe.value!.title, photoRef: recipe.value!.photoRef),
      ),
    );
    if (face == null) return const SizedBox.shrink();
    final photoRef = face.photoRef;
    return FolderTile(
      title: face.title,
      subtitle: context.l10n.library_noFolder,
      images: [
        if (photoRef != null)
          ResizeImage.resizeIfNeeded(
            _UnsortedRecipeTileState._photoCacheWidth,
            null,
            ref.watch(recipePhotosProvider).imageFor(photoRef),
          ),
      ],
      placeholderIcon: Symbols.restaurant_rounded,
      onTap: onTap,
    );
  }
}
