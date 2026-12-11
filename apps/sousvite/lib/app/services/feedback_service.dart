import 'dart:convert';

import 'package:data/data.dart';
import 'package:domain/domain.dart';
import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'package:sousvite/app/services/error_reporter.dart';

part 'feedback_service.freezed.dart';
part 'feedback_service.g.dart';

/// A bug report or suggestion the user writes in the app.
@freezed
abstract class FeedbackReport with _$FeedbackReport {
  const factory({
    /// What happened, or the idea, in the user's words.
    @Default('') String message,

    /// Where to reply, if the user typed it. Empty for none.
    @Default('') String email,

    /// A PNG of the screen the report is about, if the user captured one.
    Uint8List? screenshot,

    /// The app location of [screenshot], such as `/library/folders/<id>`.
    String? location,

    /// The recipe on the screen of [screenshot], with all its parts as they
    /// were when it was captured, so the report can be reproduced.
    RecipeSnapshot? recipe,
  }) = _FeedbackReport;
}

/// Sends what users report from the app.
///
/// [SentryFeedbackService] when the build passes a Sentry DSN, otherwise
/// [DebugFeedbackService], as for [ErrorReporter].
abstract interface class FeedbackService() {
  Future<void> send(FeedbackReport report);
}

/// Prints reports to the debug console. Used when no Sentry DSN is set, as
/// in local runs, tests, and CI.
class const DebugFeedbackService() implements FeedbackService {
  @override
  Future<void> send(FeedbackReport report) async {
    final location = report.location;
    final recipe = report.recipe?.recipe.title;
    debugPrint(
      'Feedback: ${report.message}'
      '${location == null ? '' : ' (at $location)'}'
      '${recipe == null ? '' : ' with "$recipe"'}',
    );
  }
}

/// Sends reports to Sentry's User Feedback, with the screenshot and the
/// recipe attached.
class const SentryFeedbackService(
  /// Where reports go. [HubAdapter] in the app; a fake in tests.
  final Hub _hub,
) implements FeedbackService {
  /// The name of the recipe attachment. It holds [RecipeSnapshotJson] text,
  /// the same JSON a recipe version stores, so it reads back with
  /// [RecipeSnapshotJson.decode].
  static const recipeFileName = 'recipe.json';

  @override
  Future<void> send(FeedbackReport report) async {
    final hint = Hint();
    if (report.screenshot case final png?) {
      hint.screenshot = SentryAttachment.fromScreenshotData(png);
    }
    if (report.recipe case final recipe?) {
      hint.attachments.add(
        SentryAttachment.fromUint8List(
          utf8.encode(RecipeSnapshotJson.encode(recipe)),
          recipeFileName,
          contentType: 'application/json',
        ),
      );
    }
    await _hub.captureFeedback(
      SentryFeedback(
        message: report.message,
        contactEmail: report.email.isEmpty ? null : report.email,
        url: report.location,
      ),
      hint: hint,
    );
  }
}

@Riverpod(keepAlive: true)
FeedbackService feedbackService(Ref ref) => ref.watch(sentryDsnProvider).isEmpty
    ? const DebugFeedbackService()
    : SentryFeedbackService(HubAdapter());
