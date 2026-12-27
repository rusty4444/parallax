import 'package:flutter/material.dart';

import 'app_theme.dart';
import 'chat_backend.dart';
import 'l10n/app_localizations.dart';

/// Distinguishes an unsynced account from one that truly has no rooms.
class RoomSyncPanel extends StatelessWidget {
  const RoomSyncPanel({
    super.key,
    required this.backend,
    required this.palette,
  });

  final ChatBackend backend;
  final AppPalette palette;

  @override
  Widget build(BuildContext context) {
    final l10n = ParallaxLocalizations.of(context);
    final failed = backend.roomSyncState == RoomSyncState.error;
    final detail = switch (backend.roomSyncIssue) {
      RoomSyncIssue.network => l10n.t('room_media_sync_issue_network'),
      RoomSyncIssue.homeserver => l10n.t('room_media_sync_issue_homeserver'),
      RoomSyncIssue.processing => l10n.t('room_media_sync_issue_processing'),
      null => l10n.t('room_media_sync_large_accounts'),
    };
    return LayoutBuilder(
      builder: (context, viewport) => SingleChildScrollView(
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: viewport.maxHeight),
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(30),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (failed)
                    Icon(
                      Icons.sync_problem_rounded,
                      size: 46,
                      color: palette.secondary,
                    )
                  else
                    CircularProgressIndicator(color: palette.accent),
                  const SizedBox(height: 18),
                  Text(
                    failed
                        ? l10n.t('room_media_sync_failed')
                        : l10n.t('room_media_syncing_rooms'),
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: palette.foreground,
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 7),
                  Text(
                    detail,
                    textAlign: TextAlign.center,
                    style: TextStyle(color: palette.muted, height: 1.4),
                  ),
                  if (failed) ...[
                    const SizedBox(height: 18),
                    FilledButton.icon(
                      onPressed: () => backend.refreshRooms(),
                      icon: const Icon(Icons.refresh_rounded),
                      label: Text(l10n.t('room_media_retry_sync')),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
