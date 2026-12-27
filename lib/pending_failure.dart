// Why an outbox send failed, in words (the raw error stays available).

import 'l10n/app_localizations.dart';

/// A short reason for a failed send, from the outbox's stored error.
String pendingFailureReason(String? error) {
  final l10n = ParallaxLocalizations.current;
  final text = (error ?? '').trim();
  if (text.isEmpty) return l10n.t('backend_failure_unknown');
  final lower = text.toLowerCase();
  bool has(String part) => lower.contains(part);
  if (has('another secure operation') || has('a send is already in progress')) {
    return l10n.t('backend_failure_still_sending');
  }
  if (has('m_too_large') || has('413') || has('too large')) {
    return l10n.t('backend_failure_too_large');
  }
  if (has('m_limit_exceeded') || has('429')) {
    return l10n.t('backend_failure_rate_limited');
  }
  if (has('timeoutexception') || has('timed out')) {
    return l10n.t('backend_failure_timeout');
  }
  if (has('socketexception') ||
      has('clientexception') ||
      has('failed host lookup') ||
      has('connection')) {
    return l10n.t('backend_failure_no_connection');
  }
  if (has('room is no longer joined')) {
    return l10n.t('backend_failure_not_in_room');
  }
  if (has('reply target is unavailable')) {
    return l10n.t('backend_failure_reply_unavailable');
  }
  if (has('can no longer be edited')) {
    return l10n.t('backend_failure_cannot_edit');
  }
  if (has('encrypted send was cancelled')) {
    return l10n.t('backend_failure_devices_unapproved');
  }
  if (has('recipient encryption') ||
      has('encrypted-room participants') ||
      has('blocked encryption identity') ||
      has('encrypted recipients')) {
    return l10n.t('backend_failure_encryption_recipients');
  }
  if (has('still reconnecting')) return l10n.t('backend_failure_reconnecting');
  if (has('sign in again')) return l10n.t('backend_failure_sign_in_again');
  // Stored by builds that failed a send during an access-token renewal.
  if (has('unavailable session')) {
    return l10n.t('backend_failure_account_reconnecting');
  }
  if (has('not acknowledged')) {
    return l10n.t('backend_failure_not_acknowledged');
  }
  if (has('m_forbidden')) return l10n.t('backend_failure_server_refused');
  if (has('undo couldn')) return l10n.t('backend_failure_undo_save_failed');
  final first = text
      .replaceFirst(
        RegExp(r'^(Bad state|Exception|Invalid argument\(s\)|StateError): '),
        '',
      )
      .split('\n')
      .first;
  return first.length > 90 ? '${first.substring(0, 89)}…' : first;
}
