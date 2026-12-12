import 'package:design_system/design_system.dart';
import 'package:domain/domain.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sousvite/app/services/link_service.dart';
import 'package:sousvite/features/recipe/application/recipe_source.dart';
import 'package:sousvite/l10n/l10n.dart';

/// "From Serious Eats" under the recipe's name. Opens the original page
/// when the recipe has its link, and is plain text when it doesn't.
/// Hidden when the recipe names no source.
class const RecipeSourceLink({
  /// The recipe whose source this shows.
  required final RecipeId recipeId,
  super.key,
}) extends ConsumerWidget {
  /// Close to the text's cap height, so the icon reads as part of the link.
  static const double _iconSize = 16;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final source = ref.watch(recipeSourceProvider(recipeId));
    if (source == null) return const SizedBox.shrink();
    final l10n = context.l10n;
    final text = l10n.recipe_source(source.name);
    final style = context.textStyles.bodySmall;
    final link = source.link;
    if (link == null) {
      return Padding(
        padding: const EdgeInsets.only(top: AppSpacing.space2),
        child: Text(
          text,
          style: style?.copyWith(color: context.colors.onSurfaceVariant),
        ),
      );
    }
    final color = context.colors.primary;
    // Shift back by the ink's padding, so the words line up with the name.
    final shift = Directionality.of(context) == .ltr
        ? -PaddedInkWell.minPadding
        : PaddedInkWell.minPadding;
    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: Transform.translate(
        offset: Offset(shift, 0),
        child: Semantics(
          link: true,
          linkUrl: link,
          child: PaddedInkWell(
            borderRadius: AppRadii.borderSm,
            onTap: () => _open(context, ref, link),
            child: Row(
              mainAxisSize: .min,
              spacing: AppSpacing.space1,
              children: [
                Flexible(
                  child: Text(text, style: style?.copyWith(color: color)),
                ),
                Icon(
                  Symbols.open_in_new_rounded,
                  size: _iconSize,
                  color: color,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _open(BuildContext context, WidgetRef ref, Uri link) async {
    final messenger = ScaffoldMessenger.of(context);
    final failed = context.l10n.recipe_openSourceFailed;
    if (await ref.read(linkServiceProvider).open(link)) return;
    messenger.showSnackBar(SnackBar(content: Text(failed)));
  }
}
