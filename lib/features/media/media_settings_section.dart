import 'dart:async';

import 'package:flutter/material.dart';

import '../../app_theme.dart';
import '../../l10n/app_localizations.dart';
import '../../widgets.dart';
import 'media_preferences.dart';

/// Settings → Media → Uploads (Element X media upload settings): "Optimise
/// image upload quality" and the video quality note.
class MediaSettingsSection extends StatefulWidget {
  const MediaSettingsSection({
    super.key,
    required this.palette,
    this.preferences,
  });
  final AppPalette palette;

  /// Defaults to [MediaPreferences.shared].
  final MediaPreferences? preferences;

  @override
  State<MediaSettingsSection> createState() => _MediaSettingsSectionState();
}

class _MediaSettingsSectionState extends State<MediaSettingsSection> {
  MediaPreferences get _prefs => widget.preferences ?? MediaPreferences.shared;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _prefs.addListener(_changed);
    unawaited(_prefs.ensureLoaded());
  }

  @override
  void didUpdateWidget(MediaSettingsSection oldWidget) {
    super.didUpdateWidget(oldWidget);
    final previous = oldWidget.preferences ?? MediaPreferences.shared;
    if (!identical(previous, _prefs)) {
      previous.removeListener(_changed);
      _prefs.addListener(_changed);
    }
  }

  @override
  void dispose() {
    _prefs.removeListener(_changed);
    super.dispose();
  }

  void _changed() {
    if (mounted) setState(() {});
  }

  Future<void> _setOptimise(bool value) async {
    setState(() => _saving = true);
    try {
      await _prefs.setOptimiseImages(value);
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              ParallaxLocalizations.of(
                context,
              ).t('common_could_not_save_setting'),
            ),
          ),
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Eyebrow(l10n.t('media_settings_uploads'), palette: p),
        const SizedBox(height: 10),
        // Material (not a decorated box) so list tiles keep their ink.
        Material(
          color: p.surface,
          clipBehavior: Clip.antiAlias,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: BorderSide(color: p.stroke),
          ),
          child: Column(
            children: [
              SwitchListTile(
                value: _prefs.optimiseImages,
                onChanged: _saving ? null : _setOptimise,
                secondary: Icon(
                  Icons.photo_size_select_large_rounded,
                  color: p.secondary,
                ),
                title: Text(l10n.t('media_settings_optimise_images_title')),
                subtitle: Text(
                  l10n.t('media_settings_optimise_images_subtitle'),
                ),
              ),
              Divider(height: 1, color: p.stroke),
              ListTile(
                leading: Icon(Icons.videocam_outlined, color: p.secondary),
                title: Text(l10n.t('media_settings_video_quality_title')),
                subtitle: Text(l10n.t('media_settings_video_quality_subtitle')),
              ),
            ],
          ),
        ),
        // Same spacing as SettingsGroup on the settings pages.
        const SizedBox(height: 18),
      ],
    );
  }
}
