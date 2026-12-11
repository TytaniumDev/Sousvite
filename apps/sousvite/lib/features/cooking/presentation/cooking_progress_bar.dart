import 'package:domain/domain.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sousvite/features/cooking/application/cooking_steps.dart';
import 'package:sousvite/features/cooking/presentation/step_pills.dart';
import 'package:sousvite/features/recipe/recipe.dart';
import 'package:sousvite/l10n/l10n.dart';

/// Where you are, in the app bar: the [StepPills], which screen readers
/// read as "Prep · Step 2 of 5" (DESIGN_SYSTEM.md §10.3).
///
/// Rebuilds only when the step changes. The pills repaint with the swipe
/// on their own.
class const CookingProgressBar({
  /// The recipe being cooked.
  required final RecipeId recipeId,

  /// The pager the steps are in.
  required final PageController pages,
  super.key,
}) extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final progress = ref.watch(cookingProgressProvider(recipeId));
    if (progress == null) return const SizedBox.shrink();
    final sectionId = progress.sectionId;
    final section = sectionId == null
        ? null
        : ref.watch(stepSectionNameProvider(recipeId, sectionId));
    final l10n = context.l10n;
    return Semantics(
      container: true,
      label: section == null
          ? l10n.cooking_progress(progress.stepNumber, progress.stepCount)
          : l10n.cooking_sectionProgress(
              section,
              progress.stepNumber,
              progress.stepCount,
            ),
      child: StepPills(pages: pages, stepCount: progress.stepCount),
    );
  }
}
