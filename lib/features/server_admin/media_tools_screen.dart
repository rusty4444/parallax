// Media administration tools: lookup/quarantine/protect/delete by mxc:// or
// server+ID, delete local media by date/size, and purge remote media cache.
import 'package:flutter/material.dart';

import '../../app_theme.dart';
import '../rooms_admin/admin_ui.dart';
import 'server_admin_api.dart';
import 'server_admin_models.dart';
import 'server_admin_widgets.dart';

class MediaToolsScreen extends StatefulWidget {
  const MediaToolsScreen({super.key, required this.api, required this.palette});

  final ServerAdminApi api;
  final AppPalette palette;

  @override
  State<MediaToolsScreen> createState() => _MediaToolsScreenState();
}

class _MediaToolsScreenState extends State<MediaToolsScreen> {
  final _lookupCtrl = TextEditingController();
  final _sizeGtCtrl = TextEditingController(text: '0');

  MediaInfo? _mediaInfo;
  Object? _lookupError;
  bool _busy = false;

  late int _deleteBeforeTs = DateTime.now()
      .subtract(const Duration(days: 90))
      .millisecondsSinceEpoch;
  bool _keepProfiles = true;

  late int _purgeCacheBeforeTs = DateTime.now().millisecondsSinceEpoch;

  @override
  void dispose() {
    _lookupCtrl.dispose();
    _sizeGtCtrl.dispose();
    super.dispose();
  }

  Future<void> _lookup() async {
    if (_busy) return;
    final parsed = parseMxcOrMediaId(
      _lookupCtrl.text,
      defaultServerName: widget.api.homeserverName,
    );
    if (parsed == null) {
      showAdminMessage(
        context,
        'Enter mxc://server/media_id, server/media_id, or a local media ID.',
      );
      return;
    }
    setState(() {
      _busy = true;
      _lookupError = null;
    });
    try {
      final info = await widget.api.getMediaInfo(
        parsed.serverName,
        parsed.mediaId,
      );
      if (!mounted) return;
      setState(() {
        _mediaInfo = info;
        _busy = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _mediaInfo = null;
        _lookupError = e;
        _busy = false;
      });
    }
  }

  Future<void> _mediaAction(
    String title,
    String confirm,
    Future<void> Function(MediaInfo info) action, {
    bool destructive = false,
    bool clearAfter = false,
  }) async {
    final info = _mediaInfo;
    if (info == null || _busy) return;
    final ok = await confirmAction(
      context,
      title: title,
      message: '$title for mxc://${info.mediaOrigin}/${info.mediaId}?',
      confirm: confirm,
      destructive: destructive,
    );
    if (!ok || !mounted) return;
    setState(() => _busy = true);
    try {
      await action(info);
      if (!mounted) return;
      if (clearAfter) {
        setState(() {
          _mediaInfo = null;
          _busy = false;
        });
      } else {
        final refreshed = await widget.api.getMediaInfo(
          info.mediaOrigin,
          info.mediaId,
        );
        if (!mounted) return;
        setState(() {
          _mediaInfo = refreshed;
          _busy = false;
        });
      }
      showAdminMessage(context, '$title completed.');
    } catch (e) {
      if (!mounted) return;
      setState(() => _busy = false);
      showAdminMessage(context, errorMessageOf(e));
    }
  }

  Future<void> _deleteLocalByDate() async {
    if (_busy) return;
    final sizeGt = int.tryParse(_sizeGtCtrl.text.trim()) ?? 0;
    final ok = await confirmTypedAction(
      context,
      title: 'Delete local media',
      message:
          'Permanently delete local media not accessed since '
          '${formatAdminTimestamp(_deleteBeforeTs)} '
          '(larger than $sizeGt bytes, '
          '${_keepProfiles ? 'keeping' : 'including'} profile images). '
          'This cannot be undone.',
      expectedText: 'DELETE',
      confirmLabel: 'Delete local media',
    );
    if (!ok || !mounted) return;
    setState(() => _busy = true);
    try {
      final result = await widget.api.deleteLocalMedia(
        beforeTs: _deleteBeforeTs,
        sizeGt: sizeGt,
        keepProfiles: _keepProfiles,
      );
      if (!mounted) return;
      setState(() => _busy = false);
      showAdminMessage(context, 'Deleted ${result.total} local media files.');
    } catch (e) {
      if (!mounted) return;
      setState(() => _busy = false);
      showAdminMessage(context, errorMessageOf(e));
    }
  }

  Future<void> _purgeRemoteCache() async {
    if (_busy) return;
    final ok = await confirmAction(
      context,
      title: 'Purge remote media cache',
      message:
          'Drop locally cached remote media not accessed since '
          '${formatAdminTimestamp(_purgeCacheBeforeTs)}?',
      confirm: 'Purge cache',
      destructive: true,
    );
    if (!ok || !mounted) return;
    setState(() => _busy = true);
    try {
      final deleted = await widget.api.purgeRemoteMediaCache(
        beforeTs: _purgeCacheBeforeTs,
      );
      if (!mounted) return;
      setState(() => _busy = false);
      showAdminMessage(context, 'Purged $deleted cached remote media items.');
    } catch (e) {
      if (!mounted) return;
      setState(() => _busy = false);
      showAdminMessage(context, errorMessageOf(e));
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.palette;
    final info = _mediaInfo;
    return AdminPage(
      palette: p,
      title: 'Media tools',
      busy: _busy,
      body: ListView(
        padding: const EdgeInsets.only(bottom: 32),
        children: [
          AdminSection(
            palette: p,
            title: 'Inspect or moderate by ID',
            children: [
              Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    TextField(
                      controller: _lookupCtrl,
                      onSubmitted: (_) => _lookup(),
                      decoration: const InputDecoration(
                        labelText: 'mxc://server/media_id or local ID',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 10),
                    FilledButton(
                      onPressed: _busy ? null : _lookup,
                      child: const Text('Look up media'),
                    ),
                  ],
                ),
              ),
              if (_lookupError != null)
                Padding(
                  padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
                  child: Text(
                    errorMessageOf(_lookupError!),
                    style: const TextStyle(color: Color(0xFFFF6B5E)),
                  ),
                ),
              if (info != null)
                Padding(
                  padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CopyableIdText(
                        'mxc://${info.mediaOrigin}/${info.mediaId}',
                        style: TextStyle(
                          color: p.foreground,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${info.uploadName ?? 'Unnamed'} · ${info.mediaType} · '
                        '${formatAdminBytes(info.mediaLength)}\n'
                        'Created: ${formatAdminTimestamp(info.createdTsMs)} · '
                        'Last accessed: ${formatAdminTimestamp(info.lastAccessTsMs)}'
                        '${info.userId != null ? '\nUploader: ${info.userId}' : ''}',
                        style: TextStyle(color: p.muted, fontSize: 12),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: [
                          if (info.isQuarantined)
                            AdminStatusChip(
                              palette: p,
                              label: 'Quarantined',
                              color: const Color(0xFFD7263D),
                            ),
                          if (info.safeFromQuarantine)
                            AdminStatusChip(
                              palette: p,
                              label: 'Protected',
                              color: const Color(0xFF4CAF50),
                            ),
                          OutlinedButton(
                            onPressed: (_busy || info.safeFromQuarantine)
                                ? null
                                : () => _mediaAction(
                                    info.isQuarantined
                                        ? 'Unquarantine media'
                                        : 'Quarantine media',
                                    info.isQuarantined
                                        ? 'Unquarantine'
                                        : 'Quarantine',
                                    (m) => info.isQuarantined
                                        ? widget.api.unquarantineMedia(
                                            m.mediaOrigin,
                                            m.mediaId,
                                          )
                                        : widget.api.quarantineMedia(
                                            m.mediaOrigin,
                                            m.mediaId,
                                          ),
                                    destructive: !info.isQuarantined,
                                  ),
                            child: Text(
                              info.safeFromQuarantine
                                  ? 'Protected'
                                  : (info.isQuarantined
                                        ? 'Unquarantine'
                                        : 'Quarantine'),
                            ),
                          ),
                          OutlinedButton(
                            onPressed: (_busy || info.isQuarantined)
                                ? null
                                : () => _mediaAction(
                                    info.safeFromQuarantine
                                        ? 'Unprotect media'
                                        : 'Protect media',
                                    info.safeFromQuarantine
                                        ? 'Unprotect'
                                        : 'Protect',
                                    (m) => info.safeFromQuarantine
                                        ? widget.api.unprotectMedia(m.mediaId)
                                        : widget.api.protectMedia(m.mediaId),
                                  ),
                            child: Text(
                              info.isQuarantined
                                  ? 'In quarantine'
                                  : (info.safeFromQuarantine
                                        ? 'Unprotect'
                                        : 'Protect'),
                            ),
                          ),
                          FilledButton(
                            style: FilledButton.styleFrom(
                              backgroundColor: const Color(0xFFD7263D),
                              foregroundColor: Colors.white,
                            ),
                            onPressed: _busy
                                ? null
                                : () => _mediaAction(
                                    'Delete media',
                                    'Delete',
                                    (m) => widget.api.deleteMediaById(
                                      m.mediaOrigin,
                                      m.mediaId,
                                    ),
                                    destructive: true,
                                    clearAfter: true,
                                  ),
                            child: const Text('Delete'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
            ],
          ),
          AdminSection(
            palette: p,
            title: 'Delete local media by date or size',
            footer:
                'Removes local media not accessed since the cutoff date. '
                'Defaults to 90 days ago with profile pictures preserved.',
            children: [
              Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'Last accessed before: ${formatAdminTimestamp(_deleteBeforeTs)}',
                    ),
                    const SizedBox(height: 6),
                    OutlinedButton(
                      onPressed: _busy
                          ? null
                          : () async {
                              final picked = await pickDateTimeMs(
                                context,
                                initial: DateTime.fromMillisecondsSinceEpoch(
                                  _deleteBeforeTs,
                                ),
                              );
                              if (picked != null && mounted) {
                                setState(() => _deleteBeforeTs = picked);
                              }
                            },
                      child: const Text('Choose cutoff date'),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: _sizeGtCtrl,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Larger than (bytes)',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ],
                ),
              ),
              SwitchListTile(
                title: const Text('Keep profile images'),
                value: _keepProfiles,
                onChanged: _busy
                    ? null
                    : (v) => setState(() => _keepProfiles = v),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(14, 4, 14, 14),
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFFD7263D),
                    foregroundColor: Colors.white,
                  ),
                  onPressed: _busy ? null : _deleteLocalByDate,
                  child: const Text('Delete local media'),
                ),
              ),
            ],
          ),
          AdminSection(
            palette: p,
            title: 'Purge remote media cache',
            footer:
                'Drops cached copies of remote media; originals on remote '
                'servers are unaffected.',
            children: [
              Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'Last accessed before: ${formatAdminTimestamp(_purgeCacheBeforeTs)}',
                    ),
                    const SizedBox(height: 6),
                    OutlinedButton(
                      onPressed: _busy
                          ? null
                          : () async {
                              final picked = await pickDateTimeMs(
                                context,
                                initial: DateTime.fromMillisecondsSinceEpoch(
                                  _purgeCacheBeforeTs,
                                ),
                              );
                              if (picked != null && mounted) {
                                setState(() => _purgeCacheBeforeTs = picked);
                              }
                            },
                      child: const Text('Choose cutoff date'),
                    ),
                    const SizedBox(height: 10),
                    FilledButton.tonal(
                      onPressed: _busy ? null : _purgeRemoteCache,
                      child: const Text('Purge remote media cache'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
