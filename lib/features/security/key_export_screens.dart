import 'dart:math';

import 'package:flutter/material.dart';

import '../../app_theme.dart';
import '../../l10n/app_localizations.dart';
import '../../widgets.dart';
import 'key_export_features.dart';
import 'security_ui.dart';

enum PassphraseStrength { weak, fair, strong }

/// Rough strength hint for an export passphrase: estimated bits from the
/// character classes used, with repeated characters discounted. Not a
/// guarantee; it only steers people away from short or repetitive phrases.
PassphraseStrength passphraseStrength(String value) {
  final runes = value.runes.toList();
  if (runes.length < 8) return PassphraseStrength.weak;
  var pool = 0;
  if (runes.any((r) => r >= 0x61 && r <= 0x7a)) pool += 26;
  if (runes.any((r) => r >= 0x41 && r <= 0x5a)) pool += 26;
  if (runes.any((r) => r >= 0x30 && r <= 0x39)) pool += 10;
  if (runes.any((r) => r < 0x80 && !_alphanumeric(r))) pool += 33;
  if (runes.any((r) => r >= 0x80)) pool += 100;
  final unique = runes.toSet().length;
  if (unique < 5) return PassphraseStrength.weak;
  // Repeated characters count half.
  final effective = unique + (runes.length - unique) / 2;
  final bits = effective * log(max(pool, 2)) / ln2;
  if (bits < 45) return PassphraseStrength.weak;
  if (bits < 70) return PassphraseStrength.fair;
  return PassphraseStrength.strong;
}

bool _alphanumeric(int r) =>
    (r >= 0x61 && r <= 0x7a) ||
    (r >= 0x41 && r <= 0x5a) ||
    (r >= 0x30 && r <= 0x39);

/// User-facing text for a failed export or import.
String keyTransferErrorText(Object error, {required bool importing}) {
  final l10n = ParallaxLocalizations.current;
  if (error is KeyTransferException) {
    switch (error.failure) {
      case KeyTransferFailure.file:
        return switch (error.format) {
          KeyExportError.badPassphrase => l10n.t(
            'sec_key_error_bad_passphrase',
          ),
          KeyExportError.notKeyFile => l10n.t('sec_key_error_not_key_file'),
          KeyExportError.damaged => l10n.t('sec_key_error_damaged'),
          KeyExportError.unsupportedVersion ||
          KeyExportError.unsupportedRounds => l10n.t(
            'sec_key_error_unsupported',
          ),
          KeyExportError.invalidContent => l10n.t(
            'sec_key_error_invalid_content',
          ),
          KeyExportError.tooLarge => l10n.t('sec_key_error_too_large'),
          null => l10n.t('sec_key_error_unreadable'),
        };
      case KeyTransferFailure.noKeys:
        return l10n.t('sec_key_error_no_keys');
      case KeyTransferFailure.sessionChanged:
        return importing
            ? l10n.t('sec_key_error_session_changed_import', {
                'kept': _keysKept(l10n, error),
              })
            : l10n.t('sec_key_error_session_changed_export');
      case KeyTransferFailure.unavailable:
        return l10n.t('sec_key_error_unavailable');
      case KeyTransferFailure.interrupted:
        return l10n.t('sec_key_error_interrupted', {
          'kept': _keysKept(l10n, error),
        });
    }
  }
  return importing
      ? l10n.t('sec_key_error_import_generic')
      : l10n.t('sec_key_error_export_generic');
}

String _keysKept(ParallaxLocalizations l10n, KeyTransferException error) =>
    l10n.t('sec_keys_kept', {'count': error.imported});

String _progressLabel(
  ParallaxLocalizations l10n,
  KeyTransferProgress? progress,
) {
  final p = progress;
  if (p == null) return l10n.t('sec_progress_starting');
  return switch (p.stage) {
    KeyTransferStage.collecting =>
      p.total == null
          ? l10n.t('sec_progress_collecting')
          : l10n.t('sec_progress_collecting_count', {
              'done': p.done ?? 0,
              'total': p.total,
            }),
    KeyTransferStage.encrypting => l10n.t('sec_progress_encrypting'),
    KeyTransferStage.decrypting => l10n.t('sec_progress_decrypting'),
    KeyTransferStage.importing =>
      p.total == null
          ? l10n.t('sec_progress_importing')
          : l10n.t('sec_progress_importing_count', {
              'done': p.done ?? 0,
              'total': p.total,
            }),
  };
}

/// Holds the latest progress and redraws only when visible text or the
/// whole-percent bar changes (imports report every key).
mixin _ProgressState<T extends StatefulWidget> on State<T> {
  KeyTransferProgress? progress;
  String? _progressKey;

  void onProgress(KeyTransferProgress next) {
    if (!mounted) return;
    progress = next;
    final percent = next.fraction == null ? -1 : (next.fraction! * 100).floor();
    final key =
        '${next.stage.index}:$percent:'
        '${(next.total ?? 0) <= 200 ? next.done : ''}';
    if (key == _progressKey) return;
    _progressKey = key;
    setState(() {});
  }
}

class _ProgressView extends StatelessWidget {
  const _ProgressView({required this.palette, required this.progress});
  final AppPalette palette;
  final KeyTransferProgress? progress;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: LinearProgressIndicator(
          key: const ValueKey('keyExport.progress'),
          minHeight: 8,
          value: progress?.fraction?.clamp(0, 1),
          color: palette.accent,
          backgroundColor: palette.raised,
        ),
      ),
      const SizedBox(height: 10),
      Text(
        _progressLabel(ParallaxLocalizations.of(context), progress),
        style: TextStyle(color: palette.muted),
      ),
    ],
  );
}

class _KeyScreenScaffold extends StatelessWidget {
  const _KeyScreenScaffold({
    required this.palette,
    required this.busy,
    required this.icon,
    required this.title,
    required this.children,
  });
  final AppPalette palette;
  final bool busy;
  final IconData icon;
  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final l10n = ParallaxLocalizations.of(context);
    return PopScope(
      canPop: !busy,
      child: Scaffold(
        body: GlowBackdrop(
          palette: palette,
          child: SafeArea(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(22, 12, 22, 40),
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: IconButton(
                    tooltip: l10n.t('common_back'),
                    onPressed: busy ? null : () => Navigator.maybePop(context),
                    icon: const Icon(Icons.arrow_back_rounded),
                  ),
                ),
                const SizedBox(height: 16),
                Icon(icon, color: palette.secondary, size: 40),
                const SizedBox(height: 12),
                Eyebrow(l10n.t('sec_encryption'), palette: palette),
                const SizedBox(height: 6),
                Text(
                  title,
                  style: TextStyle(
                    color: palette.foreground,
                    fontSize: 27,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 14),
                ...children,
              ],
            ),
          ),
        ),
      ),
    );
  }
}

TextField _passphraseField({
  required Key key,
  required TextEditingController controller,
  required String label,
  required bool enabled,
  required VoidCallback onChanged,
  String? helper,
  String? errorText,
  Color? helperColour,
}) => TextField(
  key: key,
  controller: controller,
  enabled: enabled,
  obscureText: true,
  autocorrect: false,
  enableSuggestions: false,
  enableIMEPersonalizedLearning: false,
  keyboardType: TextInputType.visiblePassword,
  onChanged: (_) => onChanged(),
  decoration: InputDecoration(
    labelText: label,
    helperText: helper,
    helperStyle: helperColour == null ? null : TextStyle(color: helperColour),
    errorText: errorText,
  ),
);

/// Element Web "Export room keys": passphrase + confirmation with a
/// strength hint, encrypted off the UI thread, then saved through the
/// system file picker as `element-keys.txt`. FLAG_SECURE is held for the
/// whole route, including its exit animation.
class KeyExportScreen extends StatefulWidget {
  const KeyExportScreen({
    super.key,
    required this.transfer,
    required this.palette,
    this.setSecureWindow,
  });

  final RoomKeyTransfer transfer;
  final AppPalette palette;
  final SetSecureWindow? setSecureWindow;

  @override
  State<KeyExportScreen> createState() => _KeyExportScreenState();
}

class _KeyExportScreenState extends State<KeyExportScreen>
    with SecureScreenState<KeyExportScreen>, _ProgressState<KeyExportScreen> {
  final _passphrase = TextEditingController();
  final _confirm = TextEditingController();
  bool _busy = false;
  bool _saving = false;
  String? _error;
  KeyExportFile? _file;
  bool _saved = false;

  @override
  SetSecureWindow? get secureWindowOverride => widget.setSecureWindow;

  @override
  void initState() {
    super.initState();
    protectScreen();
  }

  @override
  void dispose() {
    _passphrase.clear();
    _confirm.clear();
    _passphrase.dispose();
    _confirm.dispose();
    super.dispose();
  }

  PassphraseStrength get _strength => passphraseStrength(_passphrase.text);

  bool get _matches => _passphrase.text == _confirm.text;

  bool get _canExport =>
      secureReady &&
      !_busy &&
      _file == null &&
      _passphrase.text.isNotEmpty &&
      _strength != PassphraseStrength.weak &&
      _matches;

  Future<void> _export() async {
    if (!_canExport) return;
    final passphrase = _passphrase.text;
    setState(() {
      _busy = true;
      _error = null;
      progress = null;
    });
    try {
      final file = await widget.transfer.export(
        passphrase,
        onProgress: onProgress,
      );
      if (!mounted) return;
      _passphrase.clear();
      _confirm.clear();
      setState(() {
        _file = file;
        _busy = false;
      });
      await _save();
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _busy = false;
        _error = keyTransferErrorText(error, importing: false);
      });
    }
  }

  Future<void> _save() async {
    final file = _file;
    if (file == null || _saving || !mounted) return;
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      final saved = await widget.transfer.files.save(
        keyExportFileName,
        file.bytes,
      );
      if (!mounted) return;
      setState(() {
        _saved = saved;
        if (!saved) {
          _error = ParallaxLocalizations.of(
            context,
          ).t('sec_key_export_not_saved');
        }
      });
    } catch (_) {
      if (mounted) {
        setState(
          () => _error = ParallaxLocalizations.of(
            context,
          ).t('sec_key_export_save_failed'),
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = ParallaxLocalizations.of(context);
    final p = widget.palette;
    final error = Theme.of(context).colorScheme.error;
    final file = _file;
    return _KeyScreenScaffold(
      palette: p,
      busy: _busy || _saving,
      icon: Icons.file_upload_outlined,
      title: l10n.t('sec_export_room_keys'),
      children: [
        if (secureError != null)
          Text(secureError!, style: TextStyle(color: error))
        else if (!secureReady)
          const Center(child: CircularProgressIndicator())
        else if (file != null) ...[
          SecurityCard(
            palette: p,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  _saved
                      ? l10n.t('sec_exported_keys_count', {
                          'count': file.keyCount,
                        })
                      : l10n.t('sec_encrypted_keys_count', {
                          'count': file.keyCount,
                        }),
                  key: const ValueKey('keyExport.result'),
                  style: TextStyle(
                    color: p.foreground,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  _saved
                      ? l10n.t('sec_key_export_saved_body', {
                          'fileName': keyExportFileName,
                        })
                      : l10n.t('sec_key_export_save_prompt'),
                  style: TextStyle(color: p.muted, height: 1.4),
                ),
              ],
            ),
          ),
          if (_error != null) ...[
            const SizedBox(height: 14),
            Text(_error!, style: TextStyle(color: error)),
          ],
          const SizedBox(height: 22),
          if (_saved)
            AccentButton(
              palette: p,
              label: l10n.t('common_done'),
              icon: Icons.check_rounded,
              onPressed: () => Navigator.pop(context, true),
            )
          else
            AccentButton(
              palette: p,
              label: _saving
                  ? l10n.t('common_saving')
                  : l10n.t('sec_save_file'),
              icon: Icons.save_alt_rounded,
              onPressed: _saving ? null : _save,
            ),
        ] else ...[
          Text(
            l10n.t('sec_key_export_intro'),
            style: TextStyle(color: p.foreground, height: 1.4),
          ),
          const SizedBox(height: 14),
          SecurityCard(
            palette: p,
            borderColor: error.withValues(alpha: 0.5),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.warning_amber_rounded, color: error),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    l10n.t('sec_key_export_warning'),
                    style: TextStyle(color: p.foreground, height: 1.4),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          _passphraseField(
            key: const ValueKey('keyExport.passphrase'),
            controller: _passphrase,
            label: l10n.t('sec_enter_passphrase'),
            enabled: !_busy,
            onChanged: () => setState(() {}),
            helper: _passphrase.text.isEmpty
                ? null
                : switch (_strength) {
                    PassphraseStrength.weak => l10n.t('sec_passphrase_weak'),
                    PassphraseStrength.fair => l10n.t('sec_passphrase_fair'),
                    PassphraseStrength.strong => l10n.t(
                      'sec_passphrase_strong',
                    ),
                  },
            helperColour: _passphrase.text.isEmpty
                ? null
                : switch (_strength) {
                    PassphraseStrength.weak => error,
                    PassphraseStrength.fair => p.muted,
                    PassphraseStrength.strong => p.secondary,
                  },
          ),
          const SizedBox(height: 10),
          _passphraseField(
            key: const ValueKey('keyExport.confirm'),
            controller: _confirm,
            label: l10n.t('sec_confirm_passphrase'),
            enabled: !_busy,
            onChanged: () => setState(() {}),
            errorText: _confirm.text.isNotEmpty && !_matches
                ? l10n.t('sec_passphrases_must_match')
                : null,
          ),
          if (_busy) ...[
            const SizedBox(height: 20),
            _ProgressView(palette: p, progress: progress),
          ],
          if (_error != null) ...[
            const SizedBox(height: 14),
            Text(_error!, style: TextStyle(color: error)),
          ],
          const SizedBox(height: 22),
          AccentButton(
            palette: p,
            label: _busy ? l10n.t('sec_exporting') : l10n.t('sec_export'),
            icon: Icons.file_upload_outlined,
            onPressed: _canExport ? _export : null,
          ),
        ],
      ],
    );
  }
}

/// Element Web "Import room keys": choose a file, enter its passphrase,
/// then report "Imported N of M keys". FLAG_SECURE is held for the route.
class KeyImportScreen extends StatefulWidget {
  const KeyImportScreen({
    super.key,
    required this.transfer,
    required this.palette,
    this.setSecureWindow,
  });

  final RoomKeyTransfer transfer;
  final AppPalette palette;
  final SetSecureWindow? setSecureWindow;

  @override
  State<KeyImportScreen> createState() => _KeyImportScreenState();
}

class _KeyImportScreenState extends State<KeyImportScreen>
    with SecureScreenState<KeyImportScreen>, _ProgressState<KeyImportScreen> {
  final _passphrase = TextEditingController();
  PickedKeyFile? _file;
  bool _picking = false;
  bool _busy = false;
  String? _error;
  KeyImportResult? _result;

  @override
  SetSecureWindow? get secureWindowOverride => widget.setSecureWindow;

  @override
  void initState() {
    super.initState();
    protectScreen();
  }

  @override
  void dispose() {
    _passphrase.clear();
    _passphrase.dispose();
    super.dispose();
  }

  bool get _canImport =>
      secureReady &&
      !_busy &&
      !_picking &&
      _file != null &&
      _passphrase.text.isNotEmpty &&
      _result == null;

  Future<void> _pick() async {
    if (_busy || _picking) return;
    setState(() {
      _picking = true;
      _error = null;
    });
    try {
      final file = await widget.transfer.files.pick();
      if (!mounted || file == null) return;
      setState(() => _file = file);
    } on KeyExportFormatException catch (error) {
      if (mounted) {
        setState(
          () => _error = keyTransferErrorText(
            KeyTransferException(KeyTransferFailure.file, format: error.error),
            importing: true,
          ),
        );
      }
    } catch (_) {
      if (mounted) {
        setState(
          () => _error = ParallaxLocalizations.of(
            context,
          ).t('sec_could_not_open_file'),
        );
      }
    } finally {
      if (mounted) setState(() => _picking = false);
    }
  }

  Future<void> _import() async {
    final file = _file;
    if (!_canImport || file == null) return;
    final passphrase = _passphrase.text;
    setState(() {
      _busy = true;
      _error = null;
      progress = null;
    });
    try {
      final result = await widget.transfer.import(
        file.bytes,
        passphrase,
        onProgress: onProgress,
      );
      if (!mounted) return;
      _passphrase.clear();
      setState(() {
        _result = result;
        _busy = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _busy = false;
        _error = keyTransferErrorText(error, importing: true);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = ParallaxLocalizations.of(context);
    final p = widget.palette;
    final error = Theme.of(context).colorScheme.error;
    final result = _result;
    final file = _file;
    return _KeyScreenScaffold(
      palette: p,
      busy: _busy,
      icon: Icons.file_download_outlined,
      title: l10n.t('sec_import_room_keys'),
      children: [
        if (secureError != null)
          Text(secureError!, style: TextStyle(color: error))
        else if (!secureReady)
          const Center(child: CircularProgressIndicator())
        else if (result != null) ...[
          SecurityCard(
            palette: p,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  l10n.t('sec_imported_keys_count', {
                    'imported': result.imported,
                    'total': result.total,
                  }),
                  key: const ValueKey('keyImport.result'),
                  style: TextStyle(
                    color: p.foreground,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  [
                    if (result.imported < result.total)
                      l10n.t('sec_key_import_skipped'),
                    if (result.imported > 0)
                      l10n.t('sec_key_import_unlocked_note'),
                  ].join(' '),
                  style: TextStyle(color: p.muted, height: 1.4),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          AccentButton(
            palette: p,
            label: l10n.t('common_done'),
            icon: Icons.check_rounded,
            onPressed: () => Navigator.pop(context, true),
          ),
        ] else ...[
          Text(
            l10n.t('sec_key_import_intro'),
            style: TextStyle(color: p.foreground, height: 1.4),
          ),
          const SizedBox(height: 8),
          Text(
            l10n.t('sec_key_import_passphrase_hint'),
            style: TextStyle(color: p.muted, height: 1.4),
          ),
          const SizedBox(height: 18),
          SecurityCard(
            palette: p,
            child: Row(
              children: [
                Icon(Icons.description_outlined, color: p.secondary),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    file?.name ?? l10n.t('sec_no_file_chosen'),
                    key: const ValueKey('keyImport.fileName'),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: file == null ? p.muted : p.foreground,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                TextButton(
                  onPressed: _busy || _picking ? null : _pick,
                  child: Text(
                    file == null
                        ? l10n.t('sec_choose_file')
                        : l10n.t('sec_change'),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          _passphraseField(
            key: const ValueKey('keyImport.passphrase'),
            controller: _passphrase,
            label: l10n.t('sec_enter_passphrase'),
            enabled: !_busy,
            onChanged: () => setState(() {}),
          ),
          if (_busy) ...[
            const SizedBox(height: 20),
            _ProgressView(palette: p, progress: progress),
          ],
          if (_error != null) ...[
            const SizedBox(height: 14),
            Text(
              _error!,
              key: const ValueKey('keyImport.error'),
              style: TextStyle(color: error),
            ),
          ],
          const SizedBox(height: 22),
          AccentButton(
            palette: p,
            label: _busy ? l10n.t('sec_importing') : l10n.t('sec_import'),
            icon: Icons.file_download_outlined,
            onPressed: _canImport ? _import : null,
          ),
        ],
      ],
    );
  }
}
