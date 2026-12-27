import 'package:flutter/foundation.dart';

import '../../chat_backend.dart';
import '../../hooks/hook_types.dart';
import '../../l10n/app_localizations.dart';
import '../../room_events.dart';
import 'delayed_events.dart';
import 'matrix_scheduled.dart';
import 'schedule_presets.dart';
import 'scheduled_store.dart';

export 'delayed_events.dart'
    show
        DelayedEventException,
        DelayedEventFailure,
        DelayedEventsCapability,
        DelayedRoomEventSender;
export 'scheduled_store.dart' show ScheduledMessage;

enum ScheduledLoadState { idle, loading, ready, failed }

/// "Send later" (MSC4140 delayed events) for the scheduled module.
///
/// The live implementation is [MatrixScheduledMessages]; tests implement
/// this directly on a fake backend.
abstract interface class ScheduledFeatures {
  /// Notifies when the scheduled list or its load state changes.
  Listenable get scheduledUpdates;

  ScheduledLoadState get scheduledState;

  /// True when the last refresh could not read local records (previews of
  /// encrypted messages may be missing).
  bool get localRecordsUnavailable;

  /// Scheduled messages in [roomId], earliest first (cached).
  List<ScheduledMessage> scheduledIn(String roomId);

  /// Starts the first load (idempotent, never notifies synchronously).
  void ensureScheduledLoaded();

  /// Re-reads local records and the server list (single-flight).
  Future<void> refreshScheduled();

  /// Homeserver support and limits (cached briefly).
  Future<DelayedEventsCapability> delayedEventsCapability({
    bool refresh = false,
  });

  /// Schedules [draft] (composed exactly like a normal send) for [sendAt].
  Future<ScheduledMessage> scheduleDraft(
    String roomId,
    ComposerDraft draft,
    DateTime sendAt,
  );

  Future<void> sendScheduledNow(ScheduledMessage message);
  Future<void> cancelScheduled(ScheduledMessage message);

  /// Schedules the same content at [sendAt], then cancels the original.
  Future<ScheduledMessage> rescheduleScheduled(
    ScheduledMessage message,
    DateTime sendAt,
  );
}

final Expando<MatrixScheduledMessages> _matrixScheduled = Expando(
  'parallax.scheduled',
);

/// Scheduled messages for [backend], or null when unsupported.
ScheduledFeatures? scheduledFeaturesOf(ChatBackend backend) {
  if (backend is ScheduledFeatures) return backend as ScheduledFeatures;
  if (backend is MatrixSdkAccess && backend is DelayedRoomEventSender) {
    return _matrixScheduled[backend] ??= MatrixScheduledMessages(
      backend,
      backend as MatrixSdkAccess,
      backend as DelayedRoomEventSender,
    );
  }
  return null;
}

/// User-facing text for a scheduling failure.
String scheduledErrorMessage(Object error, {ParallaxLocalizations? l10n}) {
  final loc = l10n ?? ParallaxLocalizations.current;
  if (error is DelayedEventException) {
    return switch (error.kind) {
      DelayedEventFailure.unsupported => loc.t('scheduled_err_unsupported'),
      DelayedEventFailure.delayTooLarge =>
        error.maxDelay == null
            ? loc.t('scheduled_err_too_far')
            : loc.t('scheduled_err_max_delay', {
                'duration': describeDuration(error.maxDelay!, l10n: loc),
              }),
      DelayedEventFailure.limited => loc.t('scheduled_err_limited'),
      DelayedEventFailure.notFound => loc.t('scheduled_err_not_found'),
      DelayedEventFailure.sentImmediately => loc.t(
        'scheduled_err_sent_immediately',
      ),
      DelayedEventFailure.encryptionUnavailable => loc.t(
        'scheduled_err_encryption_unavailable',
      ),
      DelayedEventFailure.probeFailed => loc.t('scheduled_err_probe_failed'),
      DelayedEventFailure.invalidResponse => loc.t(
        'scheduled_err_invalid_response',
      ),
    };
  }
  if (error is ScheduleInputError) return error.message;
  return loc.t('scheduled_err_generic');
}

/// A user-facing reason a schedule request was refused or only partly done.
class ScheduleInputError implements Exception {
  const ScheduleInputError(this.message);
  final String message;

  @override
  String toString() => 'ScheduleInputError: $message';
}
