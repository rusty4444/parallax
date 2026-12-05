# Built-in GIF sharing (bundled catalogue)

## What ships

**Catalogue: 3,119 reactions — 879 Noto + 2,240 Fluent — 330 MB of optimised
144×144 GIFs (average ~106 KB each), plus a JSON manifest and licence texts.**

The compose bar's animated-emoji button (clapperboard icon, beside the
microphone) opens an offline picker
containing the full **Google Noto animated-emoji** set and **Microsoft Fluent
animated-emoji** set (including Fluent skin-tone variants). Search is local,
by name, tag and category. Tapping a reaction loads its bundled bytes and
queues them as an `image/gif` through the existing durable media outbox:
encrypt-before-upload in E2EE rooms, undo-send window, retry on failure.
`BackendSessionOwner` fences the picker and asset load against account
replacement (including sign-out/sign-in of the same account).

No API key, provider account, homeserver setup or network access is involved.
Recipients on any Matrix client get a normal animated `m.image` GIF.

## Artwork and licences

- **Noto**: Google Fonts animated emoji, CC BY 4.0. The official index lists
  881 entries; © (`a9_fe0f`) and ® (`ae_fe0f`) have no published GIF, so 879
  ship. Downscaled 512→144 px, frame rate capped at 12 fps, re-encoded as
  optimised GIFs (ffmpeg palette + gifsicle `-O3 --lossy`). Attribution and
  full licence text: `assets/gif/licenses/noto-cc-by-4.0.txt`, also shown in
  the picker's footer license dialog.
- **Fluent**: microsoft/fluentui-emoji-animated, MIT. Animated PNGs converted
  to 144 px optimised GIFs at 12 fps. Skin-tone variants are separate
  catalogue entries labelled "(light skin tone)" etc. One upstream file is
  absent from GitHub's LFS storage (man_with_white_cane_facing_right,
  medium-dark) and is skipped; every other animated file ships.
  Licence: `assets/gif/licenses/fluent-mit.txt`.

## Rebuilding the catalogue

```sh
# Sources (resumable cache under PARALLAX_GIF_SRC):
python3 tools/fetch_gif_sources.py
# Re-encode + manifest + licence files into assets/gif/:
python3 tools/build_gif_catalog.py
```

Requires ffmpeg and gifsicle. `PARALLAX_GIF_SRC` points at the source cache
(default `/Volumes/Storage/Hermes/workspace/parallax-gif-assets`);
`PARALLAX_REPO` overrides the checkout (default: the script's parent).

Gotchas encoded in the scripts: Fluent must be fetched from GitHub's LFS
**media** endpoint (raw URLs return LFS pointer text); animated WebP gives no
size win over optimised GIF here because WebP animation has no temporal
compression; per-frame gradients dominate size, so the pipeline caps
resolution, fps and palette and applies gifsicle lossy compression.

## Code map

- `lib/features/gif/gif_catalog.dart` — manifest parsing, local search ranking.
- `lib/features/gif/gif_picker.dart` — picker sheet, `Image.asset` previews,
  attribution footer + full-licence dialog.
- `lib/features/gif/gif_hooks.dart` — compose-bar trailing action, session-fenced send
  through `MessagingFeatures.queueMedia` (legacy backends: direct guarded
  attachment send).
- `assets/gif/manifest.json` — item ids, labels, tags, categories, asset
  paths, byte sizes. Noto entries sorted by official popularity, Fluent A–Z.
- Tests: `test/gif_picker_test.dart` (catalogue + picker + send with fixture
  bundles), `test/gif_catalog_assets_test.dart` (real bundled artwork smoke
  test: counts, unique paths, GIF magic bytes, licence files).

## Size trade-off (measured, 22 Nov 2026)

The full set is inherently heavy in GIF form. Measured on the same sources:
256 px/128 colours ≈ 1 MB/item (unusable); 160 px/12 fps/96 colours ≈ 414 MB
total; **144 px/12 fps/80 colours ≈ 330 MB total (shipped)**; 128 px/10 fps/
64 colours ≈ 175 MB but visibly pixelated in review. The shipped setting is
the balance point; raise `SIZE`/`FPS`/`COLORS` in the pipeline for a
higher-quality build or drop them for a leaner one. A future self-hosted
expansion pack could move the bulk out of the app download.

## History

An earlier provider-backed draft (GIPHY/KLIPY search) was abandoned: both
providers require written approval for encrypted Matrix re-hosting, plus
production keys and pricing. The bundled catalogue needs none of that. If a
provider is ever approved later, remote search can be added as a second tab
with this bundle as the offline fallback.
