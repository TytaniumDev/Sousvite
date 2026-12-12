import 'package:domain/domain.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:sousvite/features/recipe/application/recipe_data.dart';

part 'recipe_source.g.dart';

/// Where a recipe came from: the site's `name` ("Serious Eats"), and the
/// original page's `link` when the recipe has a usable one.
typedef RecipeSource = ({String name, Uri? link});

/// The recipe's source, or null when it names none. The name is the one
/// the import read from the page, else the link's site ("seriouseats.com").
@riverpod
RecipeSource? recipeSource(Ref ref, RecipeId recipeId) => ref.watch(
  recipeProvider(recipeId).select((recipe) {
    final value = recipe.value;
    if (value == null) return null;
    return sourceOf(value.sourceName, value.sourceUrl);
  }),
);

/// The source named by a recipe's [sourceName] and [sourceUrl], or null
/// when neither names one.
RecipeSource? sourceOf(String? sourceName, String? sourceUrl) {
  final link = parseWebLink(sourceUrl ?? '');
  final name = switch (sourceName?.trim()) {
    final name? when name.isNotEmpty => name,
    _ => link == null ? null : webLinkSite(link),
  };
  return name == null ? null : (name: name, link: link);
}
