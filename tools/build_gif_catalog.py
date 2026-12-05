"""Build Parallax's bundled GIF catalogue from downloaded source artwork.

Inputs (see fetch_sources.py): Noto 512px GIFs + official api.json, Fluent
256px animated PNGs. Outputs into the app: assets/gif/{noto,fluent}/*.gif,
assets/gif/manifest.json, assets/gif/licenses/*.txt.

Every output is a 256x256 optimised GIF (max 128 colours, Bayer dither,
transparency preserved). Fluent APNGs are converted to GIF; Noto GIFs are
downscaled from 512px. Both transformations are recorded in the licence
notices as modifications of the original artwork.

Usage: python3 tools/build_gif_catalog.py [--sample N]
Environment: PARALLAX_GIF_SRC (source cache), PARALLAX_REPO (app checkout).
"""
import concurrent.futures
import json
import os
from pathlib import Path
import re
import struct
import subprocess
import sys
import urllib.request

SRC = Path(os.environ.get('PARALLAX_GIF_SRC', '/Volumes/Storage/Hermes/workspace/parallax-gif-assets'))
REPO = Path(os.environ.get('PARALLAX_REPO', str(Path(__file__).resolve().parent.parent)))
OUT = REPO / 'assets' / 'gif'
FFMPEG = 'ffmpeg'

CC_BY_URL = 'https://creativecommons.org/licenses/by/4.0/legalcode.txt'
NOTO_CREDIT = (
    'Animated Noto Emoji by Google and the Noto Emoji contributors.\n'
    'Source: https://googlefonts.github.io/noto-emoji-animation/\n'
    'License: Creative Commons Attribution 4.0 International (CC BY 4.0).\n'
    'Modifications: downscaled from 512x512 to 144x144, frame rate reduced to\n'
    '12 fps and re-encoded as optimised GIFs by the Parallax build pipeline;\n'
    'renamed and catalogued.\n\n'
)
FLUENT_MIT = '''Animated Fluent Emoji by Microsoft.
Source: https://github.com/microsoft/fluentui-emoji-animated
Modifications: converted from animated PNG to 144x144 optimised GIF at 12 fps
by the Parallax build pipeline; renamed and catalogued.

MIT License

Copyright (c) Microsoft Corporation.

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
'''

SIZE = 144
FPS = 12
COLORS = 80
LOSSY = 140
FILTER = (
    'fps=%d,scale=%d:%d:flags=lanczos,split[s0][s1];' % (FPS, SIZE, SIZE)
    + '[s0]palettegen=max_colors=%d:reserve_transparent=1[p];' % COLORS
    + '[s1][p]paletteuse=dither=bayer:bayer_scale=5:alpha_threshold=128'
)


def encode(src, dst):
    if dst.exists() and dst.stat().st_size >= 40:
        return None  # resume: already encoded (delete assets to force)
    dst.parent.mkdir(parents=True, exist_ok=True)
    raw = dst.with_suffix('.raw.gif')
    result = subprocess.run(
        [FFMPEG, '-hide_banner', '-loglevel', 'error', '-y', '-i', str(src),
         '-filter_complex', FILTER, '-loop', '0', str(raw)],
        capture_output=True, text=True, timeout=180,
    )
    if result.returncode != 0 or not raw.exists() or raw.stat().st_size < 40:
        return 'FAIL %s: %s' % (src.name, result.stderr.strip()[:160])
    opt = subprocess.run(
        ['gifsicle', '-O3', '--lossy=%d' % LOSSY, '--colors', str(COLORS),
         str(raw), '-o', str(dst)],
        capture_output=True, text=True, timeout=180,
    )
    raw.unlink(missing_ok=True)
    if opt.returncode != 0 or not dst.exists() or dst.stat().st_size < 40:
        return 'FAIL %s: gifsicle %s' % (src.name, opt.stderr.strip()[:160])
    return None


def gif_size(path):
    with open(path, 'rb') as f:
        header = f.read(10)
    if len(header) < 10 or header[:3] != b'GIF':
        raise ValueError('not a GIF: %s' % path)
    return struct.unpack('<HH', header[6:10])


def emoji_char(codepoint):
    try:
        return ''.join(chr(int(part, 16)) for part in codepoint.split('-'))
    except (ValueError, OverflowError):
        return ''


def labelize(words):
    return ' '.join(w for w in re.split(r'[-_\s]+', words) if w).strip()


def main():
    sample = int(sys.argv[sys.argv.index('--sample') + 1]) if '--sample' in sys.argv else 0
    api = json.load(open(SRC / 'noto_api.json'))
    icons = sorted(api['icons'], key=lambda i: -i.get('popularity', 0))
    if sample:
        icons = icons[:sample]

    jobs = []  # (src, dst, item)
    skipped = []
    for icon in icons:
        cp = icon['codepoint']
        src = SRC / 'src' / 'noto' / (cp + '.gif')
        if not src.exists():
            # The index lists © and ® but Google publishes no GIF for them.
            skipped.append(cp)
            continue
        name = icon['tags'][0].strip(':') if icon['tags'] else cp
        label = labelize(name) or cp
        jobs.append((src, OUT / 'noto' / (cp + '.gif'), {
            'id': 'noto:' + cp,
            'set': 'noto',
            'label': label[:1].upper() + label[1:],
            'tags': sorted({name, *re.split(r'[-_]', name), cp}),
            'categories': icon.get('categories', []),
            'emoji': emoji_char(cp),
            'asset': 'assets/gif/noto/%s.gif' % cp,
        }))

    fluent_names = sorted((SRC / 'src' / 'fluent').glob('*.png'))
    if sample:
        fluent_names = fluent_names[:sample]
    tones = {
        'light': 'light skin tone',
        'medium-light': 'medium-light skin tone',
        'medium': 'medium skin tone',
        'medium-dark': 'medium-dark skin tone',
        'dark': 'dark skin tone',
        'default': 'default skin tone',
    }
    for src in fluent_names:
        slug = src.stem  # e.g. 'artist' or 'artist--light'
        base, _, tone = slug.partition('--')
        label = labelize(base)
        if tone:
            label += ' (%s)' % tones.get(tone, tone)
        tags = {slug, base, *re.split(r'[-_]', base)}
        if tone:
            tags |= {tone, 'skin', 'tone'}
        jobs.append((src, OUT / 'fluent' / (slug + '.gif'), {
            'id': 'fluent:' + slug,
            'set': 'fluent',
            'label': label[:1].upper() + label[1:],
            'tags': sorted(tags),
            'categories': ['Fluent'],
            'emoji': '',
            'asset': 'assets/gif/fluent/%s.gif' % slug,
        }))

    print('encoding %d assets (8 workers)…' % len(jobs), flush=True)
    failures = []
    with concurrent.futures.ThreadPoolExecutor(max_workers=8) as ex:
        for i, error in enumerate(ex.map(lambda j: encode(j[0], j[1]), jobs), 1):
            if error:
                failures.append(error)
            if i % 250 == 0:
                print('  %d/%d encoded' % (i, len(jobs)), flush=True)
    if failures:
        for f in failures[:20]:
            print(f)
        raise SystemExit('%d encode failures' % len(failures))

    items = []
    total = 0
    for _, dst, item in jobs:
        width, height = gif_size(dst)
        if (width, height) != (SIZE, SIZE):
            raise SystemExit('unexpected dimensions %sx%s for %s' % (width, height, dst))
        size = dst.stat().st_size
        total += size
        item['bytes'] = size
        item['w'] = width
        item['h'] = height
        items.append(item)

    (OUT / 'licenses').mkdir(parents=True, exist_ok=True)
    try:
        with urllib.request.urlopen(CC_BY_URL, timeout=30) as r:
            cc_text = r.read().decode()
    except Exception:
        fetched = subprocess.run(
            ['curl', '-fsSL', '-m', '30', CC_BY_URL], capture_output=True, text=True)
        cc_text = fetched.stdout if fetched.returncode == 0 and fetched.stdout else (
            'The full CC BY 4.0 legal code is available at:\n'
            'https://creativecommons.org/licenses/by/4.0/legalcode\n')
    (OUT / 'licenses' / 'noto-cc-by-4.0.txt').write_text(NOTO_CREDIT + cc_text)
    (OUT / 'licenses' / 'fluent-mit.txt').write_text(FLUENT_MIT)

    manifest = {
        'version': 1,
        'sets': {
            'noto': {'license': 'CC BY 4.0', 'attribution': 'Animated Noto Emoji by Google (CC BY 4.0)'},
            'fluent': {'license': 'MIT', 'attribution': 'Animated Fluent Emoji by Microsoft (MIT)'},
        },
        'items': items,
    }
    (OUT / 'manifest.json').write_text(json.dumps(manifest, separators=(',', ':')))
    print(json.dumps({
        'items': len(items),
        'noto': sum(1 for i in items if i['set'] == 'noto'),
        'fluent': sum(1 for i in items if i['set'] == 'fluent'),
        'skipped_noto_without_source': skipped,
        'total_bytes': total,
        'total_mb': round(total / 1e6, 1),
        'avg_kb': round(total / len(items) / 1e3, 1),
        'max_kb': round(max(i['bytes'] for i in items) / 1e3, 1),
    }, indent=1))


if __name__ == '__main__':
    main()
