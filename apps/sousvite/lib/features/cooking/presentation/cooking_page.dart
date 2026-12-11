import 'package:design_system/design_system.dart';
import 'package:domain/domain.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sousvite/features/recipe/recipe.dart';
import 'package:sousvite/l10n/l10n.dart';

/// A cooking mode page: Close at the start of an app bar that stays in
/// view, with [title] filling the space up to the page actions
/// (DESIGN_SYSTEM.md §10.3).
class const CookingPage({
  /// The recipe being cooked.
  required final RecipeId recipeId,

  /// The page's content.
  required final Widget body,

  /// The app bar's title, such as the step pills, or null for none.
  final Widget? title,
  super.key,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) => PageScaffold(
    leading: CloseCookingButton(recipeId: recipeId),
    title: title,
    // The step progress and Close stay in view while cooking.
    hideOnScroll: false,
    body: body,
  );
}

/// Leaves cooking mode, keeping your place.
class const CloseCookingButton({
  /// The recipe being cooked, to go back to when there is nothing to pop.
  required final RecipeId recipeId,
  super.key,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) => IconButton(
    tooltip: context.l10n.cooking_close,
    icon: const Icon(Symbols.close_rounded),
    onPressed: () => context.canPop()
        ? context.pop()
        : context.go(RecipeRoutes.location(recipeId)),
  );
}
