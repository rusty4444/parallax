"""Download source artwork for Parallax's bundled GIF catalogue.

Fetches (resumable, into PARALLAX_GIF_SRC, default ../parallax-gif-assets):
- Noto animated emoji index + 512px GIFs from the official Google Fonts CDN.
  Two index entries (copyright a9_fe0f, registered ae_fe0f) have no published
  GIF and are skipped, leaving 879 of 881.
- Fluent animated emoji APNGs from microsoft/fluentui-emoji-animated via the
  Git LFS **media** endpoint (raw.githubusercontent.com returns LFS pointers).
  Skin-tone variants become `slug--tone.png`; the one upstream object missing
  from GitHub LFS (man_with_white_cane_facing_right medium-dark) is reported.

Then run tools/build_gif_catalog.py to re-encode and emit the app assets.
"""
import concurrent.futures
import json
import os
from pathlib import Path
import re
import time
import urllib.parse
import urllib.request

SRC = Path(os.environ.get('PARALLAX_GIF_SRC', '/Volumes/Storage/Hermes/workspace/parallax-gif-assets'))
NOTO_API = 'https://googlefonts.github.io/noto-emoji-animation/data/api.json'
NOTO_BASE = 'https://fonts.gstatic.com/s/e/notoemoji/latest/{cp}/512.gif'
FLUENT_TREE = 'https://api.github.com/repos/microsoft/fluentui-emoji-animated/git/trees/main?recursive=1'
FLUENT_BASE = 'https://media.githubusercontent.com/media/microsoft/fluentui-emoji-animated/main/'
NAME = re.compile(r'^(?P<base>.+?)_animated(?:_(?P<tone>default|light|medium-light|medium|medium-dark|dark))?\.png$')
UA = {'User-Agent': 'ParallaxGIFCatalog/1.0 (asset build)'}


def get_json(url):
    req = urllib.request.Request(url, headers=UA)
    with urllib.request.urlopen(req, timeout=45) as r:
        return json.load(r)


def fetch(url, path, magic=None, attempts=3):
    if path.exists() and path.stat().st_size > 200:
        return 'skip'
    for attempt in range(attempts):
        try:
            req = urllib.request.Request(url, headers=UA)
            with urllib.request.urlopen(req, timeout=60) as r:
                data = r.read()
            if len(data) < 40 or (magic and not data.startswith(magic)):
                raise RuntimeError('bad response body')
            tmp = path.with_suffix('.part')
            tmp.write_bytes(data)
            tmp.replace(path)
            return 'ok'
        except Exception:
            time.sleep(1 + attempt * 2)
    return 'FAIL ' + url


def main():
    (SRC / 'src' / 'noto').mkdir(parents=True, exist_ok=True)
    (SRC / 'src' / 'fluent').mkdir(parents=True, exist_ok=True)
    api = get_json(NOTO_API)
    (SRC / 'noto_api.json').write_text(json.dumps(api))
    tree = get_json(FLUENT_TREE)
    animated = [t['path'] for t in tree['tree']
                if t['path'].endswith('.png') and '/animated/' in t['path']]
    (SRC / 'fluent_files.json').write_text(json.dumps(animated))

    jobs = []
    for icon in api['icons']:
        cp = icon['codepoint']
        jobs.append((NOTO_BASE.format(cp=cp), SRC / 'src' / 'noto' / (cp + '.gif'), b'GIF'))
    seen = set()
    for path in animated:
        match = NAME.match(path.split('/')[-1])
        if not match:
            continue
        tone = match['tone']
        slug = match['base'] + ('--' + tone if tone and tone != 'default' else '')
        if slug in seen:
            slug += '--default'
        seen.add(slug)
        jobs.append((FLUENT_BASE + urllib.parse.quote(path),
                     SRC / 'src' / 'fluent' / (slug + '.png'), b'\x89PNG'))

    print('download jobs:', len(jobs), flush=True)
    fails = []
    done = 0
    with concurrent.futures.ThreadPoolExecutor(max_workers=10) as ex:
        for url, result in zip([j[0] for j in jobs], ex.map(lambda j: fetch(*j), jobs)):
            done += 1
            if result.startswith('FAIL'):
                fails.append(result)
            if done % 250 == 0:
                print('progress %d/%d, failures %d' % (done, len(jobs), len(fails)), flush=True)
    print('DONE: %d files, %d failures' % (done, len(fails)), flush=True)
    for f in fails:
        print(f, flush=True)


if __name__ == '__main__':
    main()
