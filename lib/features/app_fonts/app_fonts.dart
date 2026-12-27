// App font: one typeface for every screen of Parallax (Settings →
// Appearance → Font). It is a local display preference only; nothing is
// sent. A message sent in a message font (`message_fonts.dart`) keeps that
// font, whatever the app font is.
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart' show TextTheme, Typography;
import 'package:flutter/painting.dart';
import 'package:flutter/services.dart';

import '../../l10n/app_localizations.dart';
import '../message_fonts/message_fonts.dart' show messageFonts;

/// One typeface the whole app can be drawn in.
@immutable
class AppFont {
  const AppFont({
    required this.id,
    String label = '',
    this.labelKey,
    String description = '',
    this.descriptionKey,
    this.family,
    this.licenceAsset,
  }) : _rawLabel = label,
       _rawDescription = description;

  /// Stable ID stored in the preferences. Never rename or reuse one.
  final String id;

  final String _rawLabel;
  final String? labelKey;
  final String _rawDescription;
  final String? descriptionKey;

  /// Name shown in Settings and the picker.
  String get label =>
      labelKey == null ? _rawLabel : ParallaxLocalizations.current.t(labelKey!);

  /// A few words on the font's character, shown under its name.
  String get description => descriptionKey == null
      ? _rawDescription
      : ParallaxLocalizations.current.t(descriptionKey!);

  /// Name shown in the picker using the active [BuildContext]'s [l10n].
  String labelFor(ParallaxLocalizations l10n) =>
      labelKey == null ? _rawLabel : l10n.t(labelKey!);

  /// Description shown in the picker using the active [BuildContext]'s [l10n].
  String descriptionFor(ParallaxLocalizations l10n) =>
      descriptionKey == null ? _rawDescription : l10n.t(descriptionKey!);

  /// Flutter `fontFamily` declared in pubspec.yaml; null means the
  /// platform's own font (Roboto, San Francisco, Segoe UI …).
  final String? family;

  /// The family's OFL.txt, carrying its copyright notice. Null for the
  /// platform's font, which Parallax does not bundle.
  final String? licenceAsset;

  /// Whether this is the platform's own font rather than a bundled one.
  bool get isSystem => family == null;
}

/// Parallax's own font, used until the user picks another.
const defaultAppFont = AppFont(
  id: 'spacegrotesk',
  label: 'Space Grotesk',
  descriptionKey: 'app_fonts_desc_spacegrotesk',
  family: 'SpaceGrotesk',
  licenceAsset: 'assets/fonts/licenses/SpaceGrotesk-OFL.txt',
);

/// Every app font, in picker order. Append new fonts; do not remove or
/// rename IDs that may already be saved.
const appFonts = <AppFont>[
  defaultAppFont,
  AppFont(
    id: 'system',
    labelKey: 'app_fonts_system_label',
    descriptionKey: 'app_fonts_desc_system',
  ),
  AppFont(
    id: 'figtree',
    label: 'Figtree',
    descriptionKey: 'app_fonts_desc_figtree',
    family: 'Figtree',
    licenceAsset: 'assets/fonts/licenses/Figtree-OFL.txt',
  ),
  AppFont(
    id: 'outfit',
    label: 'Outfit',
    descriptionKey: 'app_fonts_desc_outfit',
    family: 'Outfit',
    licenceAsset: 'assets/fonts/licenses/Outfit-OFL.txt',
  ),
  AppFont(
    id: 'manrope',
    label: 'Manrope',
    descriptionKey: 'app_fonts_desc_manrope',
    family: 'Manrope',
    licenceAsset: 'assets/fonts/licenses/Manrope-OFL.txt',
  ),
  AppFont(
    id: 'karla',
    label: 'Karla',
    descriptionKey: 'app_fonts_desc_karla',
    family: 'Karla',
    licenceAsset: 'assets/fonts/licenses/Karla-OFL.txt',
  ),
  AppFont(
    id: 'nunito',
    label: 'Nunito',
    descriptionKey: 'app_fonts_desc_nunito',
    family: 'Nunito',
    licenceAsset: 'assets/fonts/licenses/Nunito-OFL.txt',
  ),
  AppFont(
    id: 'quicksand',
    label: 'Quicksand',
    descriptionKey: 'app_fonts_desc_quicksand',
    family: 'Quicksand',
    licenceAsset: 'assets/fonts/licenses/Quicksand-OFL.txt',
  ),
  AppFont(
    id: 'josefinsans',
    label: 'Josefin Sans',
    descriptionKey: 'app_fonts_desc_josefinsans',
    family: 'JosefinSans',
    licenceAsset: 'assets/fonts/licenses/JosefinSans-OFL.txt',
  ),
  AppFont(
    id: 'atkinson',
    label: 'Atkinson Hyperlegible',
    descriptionKey: 'app_fonts_desc_atkinson',
    family: 'AtkinsonHyperlegibleNext',
    licenceAsset: 'assets/fonts/licenses/AtkinsonHyperlegibleNext-OFL.txt',
  ),
  AppFont(
    id: 'lexend',
    label: 'Lexend',
    descriptionKey: 'app_fonts_desc_lexend',
    family: 'Lexend',
    licenceAsset: 'assets/fonts/licenses/Lexend-OFL.txt',
  ),
  AppFont(
    id: 'lora',
    label: 'Lora',
    descriptionKey: 'app_fonts_desc_lora',
    family: 'Lora',
    licenceAsset: 'assets/fonts/licenses/Lora-OFL.txt',
  ),
  AppFont(
    id: 'librebaskerville',
    label: 'Libre Baskerville',
    descriptionKey: 'app_fonts_desc_librebaskerville',
    family: 'LibreBaskerville',
    licenceAsset: 'assets/fonts/licenses/LibreBaskerville-OFL.txt',
  ),
  AppFont(
    id: 'bitter',
    label: 'Bitter',
    descriptionKey: 'app_fonts_desc_bitter',
    family: 'Bitter',
    licenceAsset: 'assets/fonts/licenses/Bitter-OFL.txt',
  ),
  AppFont(
    id: 'jetbrainsmono',
    label: 'JetBrains Mono',
    descriptionKey: 'app_fonts_desc_jetbrainsmono',
    family: 'JetBrainsMono',
    licenceAsset: 'assets/fonts/licenses/JetBrainsMono-OFL.txt',
  ),
  AppFont(
    id: 'comicneue',
    label: 'Comic Neue',
    descriptionKey: 'app_fonts_desc_comicneue',
    family: 'ComicNeue',
    licenceAsset: 'assets/fonts/licenses/ComicNeue-OFL.txt',
  ),
  AppFont(
    id: 'caveat',
    label: 'Caveat',
    descriptionKey: 'app_fonts_desc_caveat',
    family: 'Caveat',
    licenceAsset: 'assets/fonts/licenses/Caveat-OFL.txt',
  ),
];

/// The app font with [id]; null for null, unknown or malformed IDs.
AppFont? appFontById(String? id) {
  if (id == null) return null;
  for (final font in appFonts) {
    if (font.id == id) return font;
  }
  return null;
}

/// The platform's own text theme (light glyphs) for [platform]: Roboto on
/// Android, San Francisco on Apple devices, Segoe UI on Windows.
TextTheme platformTextTheme(TargetPlatform platform) =>
    Typography.material2021(platform: platform).white;

/// A style that draws text in [font] whatever the surrounding theme is, for
/// previews (the picker shows each font in its own face). The system font
/// names the platform's family explicitly, since a null family would
/// inherit the current app font.
TextStyle appFontPreviewStyle(AppFont font, {TargetPlatform? platform}) {
  final family = font.family;
  if (family != null) return TextStyle(fontFamily: family);
  final body = platformTextTheme(platform ?? defaultTargetPlatform).bodyLarge;
  return TextStyle(
    fontFamily: body?.fontFamily,
    fontFamilyFallback: body?.fontFamilyFallback,
  );
}

bool _licencesRegistered = false;

/// Adds the licence of every bundled app font to the app's licence page
/// (families already listed as message fonts are not repeated). The files
/// are read only when that page collects licences.
void registerAppFontLicences() {
  if (_licencesRegistered) return;
  _licencesRegistered = true;
  LicenseRegistry.addLicense(appFontLicences);
}

/// One licence entry per bundled app font that is not also a message font.
@visibleForTesting
Stream<LicenseEntry> appFontLicences() async* {
  final listed = {for (final font in messageFonts) font.licenceAsset};
  for (final font in appFonts) {
    final asset = font.licenceAsset;
    if (asset == null || listed.contains(asset)) continue;
    final text = await rootBundle.loadString(asset);
    yield LicenseEntryWithLineBreaks([
      '${font.label} font',
    ], text.replaceAll('\r\n', '\n').trim());
  }
}
