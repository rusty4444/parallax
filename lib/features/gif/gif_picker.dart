// Bundled GIF picker sheet: search the local animated-emoji catalogue and
// tap a result to send it. Entirely offline; no provider or network access.
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../app_theme.dart';
import '../../l10n/app_localizations.dart';
import '../../widgets.dart';
import 'gif_catalog.dart';

/// Opens the GIF picker. Resolves to the chosen GIF, or null when dismissed.
///
/// [catalog], [bundle] and [previewBuilder] are test seams; production loads
/// the bundled catalogue and uses animated `Image.asset` previews.
Future<GifItem?> showGifPicker(
  BuildContext context, {
  required AppPalette palette,
  GifCatalog? catalog,
  AssetBundle? bundle,
  Widget Function(GifItem gif)? previewBuilder,
}) => showModalBottomSheet<GifItem>(
  context: context,
  isScrollControlled: true,
  showDragHandle: true,
  backgroundColor: palette.surface,
  builder: (_) => GifPickerSheet(
    palette: palette,
    catalog: catalog,
    bundle: bundle,
    previewBuilder: previewBuilder,
  ),
);

class GifPickerSheet extends StatefulWidget {
  const GifPickerSheet({
    super.key,
    required this.palette,
    this.catalog,
    this.bundle,
    this.previewBuilder,
  });

  final AppPalette palette;
  final GifCatalog? catalog;
  final AssetBundle? bundle;
  final Widget Function(GifItem gif)? previewBuilder;

  @override
  State<GifPickerSheet> createState() => _GifPickerSheetState();
}

class _GifPickerSheetState extends State<GifPickerSheet> {
  final _queryController = TextEditingController();
  final _focusNode = FocusNode();

  GifCatalog? _catalog;
  String? _error;
  String _query = '';
  bool _chosen = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final catalog =
          widget.catalog ?? await GifCatalog.load(bundle: widget.bundle);
      if (!mounted) return;
      setState(() {
        _catalog = catalog;
        _error = null;
      });
    } catch (_) {
      if (!mounted) return;
      final l10n = ParallaxLocalizations.of(context);
      setState(() => _error = l10n.t('gif_catalog_unavailable'));
    }
  }

  @override
  void dispose() {
    _queryController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _choose(GifItem gif) {
    if (_chosen || !mounted) return;
    _chosen = true;
    Navigator.of(context).pop(gif);
  }

  Future<void> _showLicenses() async {
    final p = widget.palette;
    var noto = '';
    var fluent = '';
    try {
      final bundle = widget.bundle ?? rootBundle;
      noto = await bundle.loadString('assets/gif/licenses/noto-cc-by-4.0.txt');
      fluent = await bundle.loadString('assets/gif/licenses/fluent-mit.txt');
    } catch (_) {
      // The short credits below remain visible even if full texts are absent.
    }
    if (!mounted) return;
    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        final dialogL10n = ParallaxLocalizations.of(dialogContext);
        return AlertDialog(
          title: Text(dialogL10n.t('gif_licenses_title')),
          content: SizedBox(
            width: 520,
            child: SingleChildScrollView(
              child: SelectableText(
                'Animated Noto Emoji by Google and the Noto Emoji contributors, '
                'licensed under CC BY 4.0.\n\n'
                '${noto.isEmpty ? 'https://creativecommons.org/licenses/by/4.0/' : noto}\n\n'
                'Animated Fluent Emoji by Microsoft, licensed under the MIT '
                'License.\n\n$fluent',
                style: TextStyle(
                  color: p.foreground,
                  fontSize: 12,
                  height: 1.4,
                ),
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: Text(dialogL10n.t('common_close')),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = ParallaxLocalizations.of(context);
    final p = widget.palette;
    final media = MediaQuery.of(context);
    final height = (media.size.height * 0.62).clamp(300.0, 560.0);
    final results = _catalog?.search(_query);
    return SafeArea(
      top: false,
      child: SizedBox(
        height: height,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
              child: Row(
                children: [
                  Expanded(
                    child: Eyebrow(l10n.t('gif_animated_emoji'), palette: p),
                  ),
                  if (results != null)
                    Text(
                      l10n.t('gif_reactions_count', {'count': results.length}),
                      style: TextStyle(color: p.muted, fontSize: 11),
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
              child: TextField(
                key: const ValueKey('gif-search-field'),
                controller: _queryController,
                focusNode: _focusNode,
                onChanged: (value) => setState(() => _query = value),
                textInputAction: TextInputAction.search,
                maxLength: 50,
                style: TextStyle(color: p.foreground, fontSize: 14),
                decoration: InputDecoration(
                  hintText: l10n.t('gif_search_hint'),
                  counterText: '',
                  hintStyle: TextStyle(color: p.muted),
                  prefixIcon: Icon(Icons.search_rounded, color: p.secondary),
                  suffixIcon: ValueListenableBuilder<TextEditingValue>(
                    valueListenable: _queryController,
                    builder: (context, value, _) => value.text.isEmpty
                        ? const SizedBox.shrink()
                        : IconButton(
                            tooltip: l10n.t('gif_clear_search'),
                            icon: Icon(Icons.close_rounded, color: p.secondary),
                            onPressed: () {
                              _queryController.clear();
                              setState(() => _query = '');
                            },
                          ),
                  ),
                  isDense: true,
                  filled: true,
                  fillColor: p.raised,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide(color: p.stroke),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide(color: p.stroke),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide(color: p.accent),
                  ),
                ),
              ),
            ),
            Expanded(child: _body(l10n, p, results)),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 10),
              child: Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 8,
                children: [
                  Text(
                    l10n.t('gif_footer_hint'),
                    style: TextStyle(color: p.muted, fontSize: 11),
                  ),
                  InkWell(
                    key: const ValueKey('gif-licenses-link'),
                    onTap: _showLicenses,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 2),
                      child: Text(
                        'Noto CC BY 4.0 · Fluent MIT',
                        style: TextStyle(
                          color: p.secondary,
                          fontSize: 11,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _body(
    ParallaxLocalizations l10n,
    AppPalette p,
    List<GifItem>? results,
  ) {
    if (_error != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Text(
            _error!,
            textAlign: TextAlign.center,
            style: TextStyle(color: p.muted, height: 1.4),
          ),
        ),
      );
    }
    if (results == null) {
      return Center(
        child: SizedBox(
          width: 28,
          height: 28,
          child: CircularProgressIndicator(strokeWidth: 2.5, color: p.accent),
        ),
      );
    }
    if (results.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Text(
            l10n.t('gif_no_matches', {'query': _query.trim()}),
            textAlign: TextAlign.center,
            style: TextStyle(color: p.muted, height: 1.4),
          ),
        ),
      );
    }
    return GridView.builder(
      key: const ValueKey('gif-grid'),
      padding: const EdgeInsets.fromLTRB(12, 2, 12, 12),
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 160,
        mainAxisSpacing: 6,
        crossAxisSpacing: 6,
      ),
      itemCount: results.length,
      itemBuilder: (context, index) {
        final gif = results[index];
        return Semantics(
          button: true,
          label: l10n.t('gif_semantics_label', {'label': gif.label}),
          excludeSemantics: true,
          child: Tooltip(
            message: gif.label,
            child: InkWell(
              key: ValueKey('gif-${gif.id}'),
              borderRadius: BorderRadius.circular(14),
              onTap: () => _choose(gif),
              child: Container(
                decoration: BoxDecoration(
                  color: p.raised,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: p.stroke),
                ),
                padding: const EdgeInsets.all(4),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child:
                      widget.previewBuilder?.call(gif) ??
                      Image.asset(
                        gif.assetPath,
                        cacheWidth: 200,
                        cacheHeight: 200,
                        fit: BoxFit.contain,
                        gaplessPlayback: true,
                        errorBuilder: (context, _, _) =>
                            Icon(Icons.broken_image_outlined, color: p.muted),
                      ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
