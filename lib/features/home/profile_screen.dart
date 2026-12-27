import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';

import '../../app_theme.dart';
import '../../chat_backend.dart';
import '../../feature_settings_scope.dart';
import '../../l10n/app_localizations.dart';
import '../../room_avatar.dart';
import 'home_features.dart';
import 'matrix_home_features.dart';
import 'settings_widgets.dart';

/// Round avatar for a user profile (reuses the room avatar loader).
class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({
    super.key,
    required this.profile,
    required this.backend,
    required this.palette,
    this.size = 52,
  });
  final HomeProfile profile;
  final ChatBackend backend;
  final AppPalette palette;
  final double size;

  @override
  Widget build(BuildContext context) => RoomAvatar(
    key: ValueKey(profile.avatarUrl),
    room: ChatRoom(
      id: profile.userId,
      name: profile.label,
      preview: '',
      lastActivity: null,
      avatarUrl: profile.avatarUrl,
    ),
    backend: backend,
    palette: palette,
    size: size,
  );
}

/// Edit display name and avatar; manage account or change password
/// (Element X `features/preferences` user profile + account).
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({
    super.key,
    required this.backend,
    required this.palette,
    required this.features,
    this.pickImage,
  });

  final ChatBackend backend;
  final AppPalette palette;
  final AccountFeatures features;

  /// Injected for tests; defaults to the gallery picker.
  final Future<XFile?> Function()? pickImage;

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late final _owner = BackendSessionOwner(widget.backend);
  final _name = TextEditingController();
  HomeProfile? _profile;
  AccountManagement? _management;
  String? _error;
  bool _loading = true;
  bool _saving = false;
  int _generation = 0;

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  @override
  void dispose() {
    _generation++;
    _name.dispose();
    _owner.release();
    super.dispose();
  }

  bool _current(int generation) =>
      mounted && _owner.isCurrent && generation == _generation;

  Future<void> _load() async {
    final generation = ++_generation;
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final profile = await widget.features.ownProfile();
      if (!_current(generation)) return;
      _profile = profile;
      _name.text = profile.displayName ?? '';
      final management = await widget.features.accountManagement();
      if (!_current(generation)) return;
      _management = management;
    } catch (_) {
      if (mounted && _current(generation)) {
        _error = ParallaxLocalizations.of(context).t('home_profile_load_error');
      }
    } finally {
      if (_current(generation)) setState(() => _loading = false);
    }
  }

  void _snack(String message) => ScaffoldMessenger.of(
    context,
  ).showSnackBar(SnackBar(content: Text(message)));

  Future<bool> _run(Future<void> Function() action, String failure) async {
    if (_saving || !_owner.isCurrent) return false;
    final generation = _generation;
    setState(() => _saving = true);
    try {
      await action();
      if (!_current(generation)) return false;
      unawaited(_load());
      return true;
    } catch (_) {
      if (_current(generation)) _snack(failure);
      return false;
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _saveName() async {
    final value = _name.text.trim();
    if (value.isEmpty || value == _profile?.displayName) return;
    final l10n = ParallaxLocalizations.of(context);
    await _run(
      () => widget.features.setDisplayName(value),
      l10n.t('home_profile_name_error'),
    );
  }

  Future<void> _changeAvatar() async {
    final l10n = ParallaxLocalizations.of(context);
    final XFile? file;
    try {
      file =
          await (widget.pickImage?.call() ??
              ImagePicker().pickImage(
                source: ImageSource.gallery,
                maxWidth: 1024,
                maxHeight: 1024,
                imageQuality: 88,
                requestFullMetadata: false,
              ));
    } catch (_) {
      if (mounted) _snack(l10n.t('home_profile_photos_error'));
      return;
    }
    if (file == null || !mounted || !_owner.isCurrent) return;
    final length = await file.length();
    if (!mounted) return;
    if (length > maxAvatarBytes) {
      _snack(l10n.t('home_profile_avatar_too_large'));
      return;
    }
    final bytes = await file.readAsBytes();
    final lower = file.name.toLowerCase();
    final mime = lower.endsWith('.png')
        ? 'image/png'
        : lower.endsWith('.webp')
        ? 'image/webp'
        : lower.endsWith('.gif')
        ? 'image/gif'
        : 'image/jpeg';
    await _run(
      () => widget.features.setAvatar(bytes, name: file!.name, mimeType: mime),
      l10n.t('home_profile_avatar_update_error'),
    );
  }

  Future<bool> _removeAvatar() => _run(
    () => widget.features.setAvatar(null),
    ParallaxLocalizations.of(context).t('home_profile_avatar_remove_error'),
  );

  Future<void> _changePassword() async {
    final result = await showDialog<(String, String)>(
      context: context,
      builder: (_) => const _ChangePasswordDialog(),
    );
    if (result == null || !mounted) return;
    final l10n = ParallaxLocalizations.of(context);
    final changed = await _run(
      () => widget.features.changePassword(
        oldPassword: result.$1,
        newPassword: result.$2,
      ),
      l10n.t('home_profile_password_change_error'),
    );
    if (changed && mounted) _snack(l10n.t('home_profile_password_changed'));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = ParallaxLocalizations.of(context);
    final p = widget.palette;
    final profile = _profile;
    final management = _management;
    return SettingsPage(
      palette: p,
      eyebrow: l10n.t('account'),
      title: l10n.t('home_profile_title'),
      children: [
        if (_loading && profile == null)
          const Center(child: CircularProgressIndicator())
        else if (profile == null)
          SettingsGroup(
            palette: p,
            children: [
              ListTile(
                title: Text(_error ?? l10n.t('home_profile_unavailable')),
                trailing: TextButton(
                  onPressed: _load,
                  child: Text(l10n.t('common_retry')),
                ),
              ),
            ],
          )
        else ...[
          Center(
            child: ProfileAvatar(
              profile: profile,
              backend: widget.backend,
              palette: p,
              size: 96,
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 8,
            children: [
              TextButton.icon(
                onPressed: _saving ? null : _changeAvatar,
                icon: const Icon(Icons.photo_camera_outlined),
                label: Text(l10n.t('home_profile_change_photo')),
              ),
              if (profile.avatarUrl != null)
                TextButton.icon(
                  onPressed: _saving ? null : _removeAvatar,
                  icon: const Icon(Icons.hide_image_outlined),
                  label: Text(l10n.t('home_profile_remove_photo')),
                ),
            ],
          ),
          const SizedBox(height: 14),
          TextField(
            controller: _name,
            maxLength: 256,
            textCapitalization: TextCapitalization.words,
            decoration: InputDecoration(
              labelText: l10n.t('home_profile_display_name'),
              suffixIcon: IconButton(
                tooltip: l10n.t('home_profile_save_display_name'),
                onPressed: _saving ? null : _saveName,
                icon: const Icon(Icons.check_rounded),
              ),
            ),
            onSubmitted: (_) => _saveName(),
          ),
          SettingsGroup(
            palette: p,
            children: [
              ListTile(
                leading: const Icon(Icons.alternate_email_rounded),
                title: Text(l10n.t('home_profile_matrix_id')),
                subtitle: SelectableText(profile.userId),
                trailing: IconButton(
                  tooltip: l10n.t('home_profile_copy_matrix_id'),
                  icon: const Icon(Icons.copy_rounded),
                  onPressed: () async {
                    await Clipboard.setData(
                      ClipboardData(text: profile.userId),
                    );
                    if (mounted) {
                      _snack(l10n.t('home_profile_matrix_id_copied'));
                    }
                  },
                ),
              ),
            ],
          ),
          SettingsGroup(
            palette: p,
            title: l10n.t('account'),
            footer: management == null
                ? null
                : management.delegated
                ? l10n.t('home_profile_delegated_footer')
                : management.canChangePassword
                ? null
                : l10n.t('home_profile_password_disallowed_footer'),
            children: [
              if (management?.url case final url?)
                ListTile(
                  leading: const Icon(Icons.manage_accounts_outlined),
                  title: Text(l10n.t('home_profile_manage_account')),
                  subtitle: Text(url.host),
                  trailing: const Icon(Icons.open_in_new_rounded),
                  onTap: () => openExternalLink(context, url),
                ),
              if (management != null &&
                  !management.delegated &&
                  management.canChangePassword)
                ListTile(
                  leading: const Icon(Icons.password_rounded),
                  title: Text(l10n.t('home_profile_change_password')),
                  onTap: _saving ? null : _changePassword,
                ),
            ],
          ),
        ],
      ],
    );
  }
}

class _ChangePasswordDialog extends StatefulWidget {
  const _ChangePasswordDialog();

  @override
  State<_ChangePasswordDialog> createState() => _ChangePasswordDialogState();
}

class _ChangePasswordDialogState extends State<_ChangePasswordDialog> {
  final _old = TextEditingController();
  final _new = TextEditingController();
  final _confirm = TextEditingController();

  @override
  void dispose() {
    for (final controller in [_old, _new, _confirm]) {
      controller.clear();
      controller.dispose();
    }
    super.dispose();
  }

  String? _problem(ParallaxLocalizations l10n) {
    if (_new.text.isEmpty) return null;
    if (_new.text.length < 8) return l10n.t('home_profile_password_too_short');
    if (_confirm.text.isNotEmpty && _confirm.text != _new.text) {
      return l10n.t('home_profile_passwords_mismatch');
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = ParallaxLocalizations.of(context);
    final problem = _problem(l10n);
    TextField field(TextEditingController controller, String label) =>
        TextField(
          controller: controller,
          obscureText: true,
          autocorrect: false,
          enableSuggestions: false,
          keyboardType: TextInputType.visiblePassword,
          decoration: InputDecoration(labelText: label),
          onChanged: (_) => setState(() {}),
        );
    final ready =
        _old.text.isNotEmpty &&
        _new.text.length >= 8 &&
        _new.text == _confirm.text;
    return AlertDialog(
      title: Text(l10n.t('home_profile_change_password')),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            field(_old, l10n.t('home_profile_current_password')),
            const SizedBox(height: 10),
            field(_new, l10n.t('home_profile_new_password')),
            const SizedBox(height: 10),
            field(_confirm, l10n.t('home_profile_confirm_new_password')),
            if (problem != null)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  problem,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              ),
            const SizedBox(height: 8),
            Text(
              l10n.t('home_profile_other_sessions_stay'),
              style: const TextStyle(fontSize: 12),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.t('common_cancel')),
        ),
        FilledButton(
          onPressed: ready
              ? () => Navigator.pop(context, (_old.text, _new.text))
              : null,
          child: Text(l10n.t('home_profile_change_password')),
        ),
      ],
    );
  }
}
