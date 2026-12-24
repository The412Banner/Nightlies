#!/usr/bin/env bash
# Makes the one package the Xbox store loads when it is first used: Bannerlator's build of the Xodus
# backend, the Windows DLLs for the games and all licence texts. Publishes nothing.
#
#   tools/xbox-package.sh OUT [APK] [BANNERLATOR]
#
# APK: a Bannerlator release (file or address; only the needed parts are loaded). Its CI builds the
# programs from tools/xbox of its repository. BANNERLATOR: a clone of that repository, for the sources.
# Makes OUT/xbox-1.tar.zst and, because the programs are GPL-3.0, OUT/xbox-1-source.tar.xz.
set -euo pipefail
out=$(mkdir -p "$1" && cd "$1" && pwd)
apk=${2:-https://github.com/The412Banner/Bannerlator/releases/download/3.5.0-pre2/Bannerlator-3.5.0-pre2-standard.apk}
repo=${3:-/root/src/Bannerlator}
rev=${BANNERLATOR_REV:-origin/main}
name=xbox-1
work=$(mktemp -d); trap 'rm -rf "$work"' EXIT
p="$work/$name"; mkdir -p "$p/bin" "$p/windows" "$p/licenses"

python3 -I - "$apk" "$p" <<'PY'
import io, sys, urllib.request, zipfile
class Remote(io.RawIOBase):
    """Reads pieces of a file on the net."""
    def __init__(s, url):
        r = urllib.request.urlopen(urllib.request.Request(url, headers={'Range': 'bytes=0-0'}))
        s.url, s.size, s.at = r.url, int(r.headers['Content-Range'].split('/')[1]), 0
    def readable(s): return True
    def seekable(s): return True
    def tell(s): return s.at
    def seek(s, n, how=0): s.at = [0, s.at, s.size][how] + n; return s.at
    def readinto(s, b):
        if s.at >= s.size: return 0
        end = min(s.at + len(b), s.size) - 1
        d = urllib.request.urlopen(urllib.request.Request(s.url, headers={'Range': f'bytes={s.at}-{end}'})).read()
        b[:len(d)] = d; s.at += len(d); return len(d)
src, out = sys.argv[1:]
z = zipfile.ZipFile(io.BufferedReader(Remote(src), 1 << 22) if src.startswith('https://') else src)
files = {'lib/arm64-v8a/libxodus_cli.so': 'bin/xodus-cli', 'lib/arm64-v8a/libxodus_service.so': 'bin/xodus-service', 'assets/xbox/bxsaveup.exe': 'bin/bxsaveup.exe'}
for n in ('xgameruntime', 'winhttp', 'windows.web', 'twinapi.appcore', 'libnghttp2', 'wintypes'): files[f'assets/xbox/windows/{n}.dll'] = f'windows/{n}.dll'
for n in ('LICENSE.xodus', 'LICENSE.nexus', 'LICENSE.LGPL-2.1', 'LICENSE.nghttp2', 'backend.lock.json', 'runtime.lock.json'): files[f'assets/xbox/{n}'] = f'licenses/{n}'
for a, b in files.items(): open(f'{out}/{b}', 'wb').write(z.read(a))
PY

# Exactly what was looked at and tested; another Bannerlator needs new sums and a new package name.
(cd "$p" && sha256sum -c --quiet) <<'SUMS'
f98431dfc2b5b3ac160b18bb551ffb972e910bd6c7a1b7d3701c59a8e72b125b  bin/xodus-cli
d44f881b4c1ae7c8690446a21201b500463851e2f80805dfdaca0cee66e0ac7a  bin/xodus-service
eabecedb3fe71d9b83b74b38839711d940cb331734e91a626f8a09034e3ce369  bin/bxsaveup.exe
50cc8e0ca762b545794e02709b805f1f5d073b6e861cf425b855c34091aa1f53  windows/xgameruntime.dll
7bcfd3a27bb7ad36d5a217227f75e93591fd14f2f203208db0677815c2ec8f82  windows/winhttp.dll
c00d718acdf19e9c0573ac2f7707b1fde0623010383609e10d5dd6fc14a02778  windows/windows.web.dll
fb61282f8781d4753152de1be181cba5f8f6676f0386349b36ef7ab7b05bc774  windows/twinapi.appcore.dll
a9c265b965d9af735886eb51e01afde905bc7ea53ed3dcc9ae18e2aebd45d8d0  windows/libnghttp2.dll
3a4ec0582fdc650e0981973997c3cf858832a5944a4860ef75890aa7bd31430b  windows/wintypes.dll
SUMS

cat > "$p/licenses/README.txt" <<'TXT'
bin/xodus-cli, bin/xodus-service: Xodus (https://github.com/xodus-gaming/xodus) with the changes of
  Nexus (https://github.com/domsvoboda/nexus-backend), DroidDeck and Bannerlator. GPL-3.0: LICENSE.xodus,
  LICENSE.nexus (MIT, Nexus' own parts). Exact state: backend.lock.json. Complete sources, with the
  changes and the way to build: xbox-1-source.tar.xz beside this package.
bin/bxsaveup.exe: Bannerlator (https://github.com/The412Banner/Bannerlator), GPL-3.0. Source in the same file.
windows/*.dll: Wine and Xodus' XGameRuntime as built by Nexus (https://github.com/domsvoboda/nexus-runtime),
  LGPL-2.1: LICENSE.LGPL-2.1. Exact state and the name of its source archive: runtime.lock.json. Changed
  here: only the marker "Wine builtin DLL" in five files, so that Wine takes them as Windows' own.
windows/libnghttp2.dll: nghttp2, MIT: LICENSE.nghttp2.
TXT
chmod 755 "$p"/bin/xodus-*; chmod 644 "$p"/bin/*.exe "$p"/windows/* "$p"/licenses/*
pack() { tar --sort=name --mtime=@1798027200 --owner=0 --group=0 --numeric-owner -C "$1" -cf - "${@:2}"; }
# The app unpacks it into a folder of its own, so there is none inside.
(cd "$p" && pack . bin windows licenses) | zstd -q -19 -f -o "$out/$name.tar.zst"

# The sources: the locked state of the backend with the changes put in, and the recipe.
if git -C "$repo" cat-file -e "$rev:tools/xbox/prepare.py" 2>/dev/null; then
    s="$work/source"; mkdir -p "$s/bannerlator"
    git -C "$repo" archive "$rev" tools/xbox app/src/main/cpp/xbox-saveup | tar x -C "$s/bannerlator"
    python3 -I "$s/bannerlator/tools/xbox/prepare.py" "$s/cache" > /dev/null
    mv "$s"/cache/source-* "$s/backend"; rm -rf "$s/backend/.git" "$s/cache"
    (cd "$s" && pack . backend bannerlator) | xz -T0 -6 > "$out/$name-source.tar.xz"
fi
cd "$out" && for f in "$name".tar.zst "$name"-source.tar.xz; do [ -f "$f" ] && echo "$(sha256sum "$f") $(stat -c %s "$f")"; done
