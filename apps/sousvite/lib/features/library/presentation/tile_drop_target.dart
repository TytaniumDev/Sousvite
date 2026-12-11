import 'dart:async';

import 'package:design_system/design_system.dart';
import 'package:flutter/physics.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sousvite/features/library/presentation/unsorted_recipe_tile.dart';

/// A tile on the library's main page that a [DraggedRecipe] can be
/// dropped on, such as a folder.
///
/// While a recipe hovers over it, the tile grows a little and a tinted
/// card shows behind it. On a drop, the recipe flies into the top of the
/// tile (its collage), the tile bounces as it lands, and then [onDrop]
/// files it.
class const TileDropTarget({
  /// Files the recipe. Runs once the recipe has flown in.
  required final Future<void> Function(DraggedRecipe recipe) onDrop,

  /// The tile.
  required final Widget child,
  super.key,
}) extends StatefulWidget {
  /// How much larger the tile grows while a recipe hovers over it.
  static const double hoverGrow = 0.08;

  /// How hard the tile bounces when a recipe lands in it.
  static const double landingKick = 2.5;

  @override
  State<TileDropTarget> createState() => _TileDropTargetState();
}

class _TileDropTargetState()
    extends State<TileDropTarget>
    with SingleTickerProviderStateMixin {
  static final _hoverCurve = SpringCurve(AppMotion.spatialFast);
  static final _tintCurve = SpringCurve(AppMotion.effectsDefault);

  /// How far the landing bounce has the tile grown, springing back to 0.
  late final AnimationController _bounce = AnimationController.unbounded(
    vsync: this,
  );

  /// Where the recipe flies to: the middle of the tile's square collage,
  /// which is as wide as the tile and starts at its top.
  Offset _target = Offset.zero;

  Offset _collageCenter() {
    final box = context.findRenderObject();
    if (mounted && box is RenderBox && box.attached) {
      final width = box.size.width;
      _target = box.localToGlobal(Offset(width / 2, width / 2));
    }
    return _target;
  }

  Future<void> _accept(DragTargetDetails<DraggedRecipe> details) async {
    final recipe = details.data;
    await recipe.flyInto(details.offset, _collageCenter);
    if (mounted && !MediaQuery.disableAnimationsOf(context)) {
      _bounce.animateWith(
        SpringSimulation(
          AppMotion.spatialFast,
          0,
          0,
          TileDropTarget.landingKick,
        ),
      );
    }
    await widget.onDrop(recipe);
    recipe.putBack();
  }

  @override
  void dispose() {
    _bounce.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => DragTarget<DraggedRecipe>(
    onWillAcceptWithDetails: (_) {
      unawaited(HapticFeedback.selectionClick());
      return true;
    },
    onAcceptWithDetails: (details) => unawaited(_accept(details)),
    builder: (context, candidates, _) {
      final hovering = candidates.isNotEmpty;
      final tint = context.colors.secondaryContainer;
      return AnimatedBuilder(
        animation: _bounce,
        builder: (context, child) =>
            Transform.scale(scale: 1 + _bounce.value, child: child),
        child: AnimatedScale(
          scale: hovering ? 1 + TileDropTarget.hoverGrow : 1,
          duration: _hoverCurve.duration,
          curve: _hoverCurve,
          child: AnimatedContainer(
            duration: _tintCurve.duration,
            curve: _tintCurve,
            decoration: BoxDecoration(
              color: hovering ? tint : tint.withValues(alpha: 0),
              borderRadius: AppRadii.borderLg,
            ),
            child: widget.child,
          ),
        ),
      );
    },
  );
}
