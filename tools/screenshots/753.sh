#!/usr/bin/env bash
# #753 Vim Snippet: Vim 9.1.0016 (vim-gtk3 2:9.1.0016-1ubuntu7.22) with UltiSnips 3.2
# Terms of the picture: gVim 9.1 (Vim License) with UltiSnips 3.2 by SirVer and contributors (GPL-3.0)
set -euo pipefail
N=753; F="examples/#753 Vim Snippet/hello.snippets"; mkdir -p "$OUT"; T=$(mktemp -d)
sudo apt-get update -qq
sudo DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends vim-gtk3 fonts-dejavu-core >/dev/null
mkdir "$T/case-snippets"
cp "$F" "$T/hello.snippets"; cp "$F" "$T/case-snippets/fixture.snippets"
cmp "$F" "$T/case-snippets/fixture.snippets"; cd "$T"
curl -fsSL --retry 3 -o ultisnips.tar.gz https://codeload.github.com/SirVer/ultisnips/tar.gz/3.2
echo '550365cdf6bf030b9e5b77e511b4e6b1427660ea6a117c4b6bb77afcb950c4ce  ultisnips.tar.gz' | sha256sum -c -
tar xzf ultisnips.tar.gz
bigwin() { (xdotool search --onlyvisible "$1" "$2" 2>/dev/null || true) | while read -r w; do
  g=$(xdotool getwindowgeometry --shell "$w" 2>/dev/null) || continue
  echo "$(( $(sed -n 's/^WIDTH=//p' <<<"$g") * $(sed -n 's/^HEIGHT=//p' <<<"$g") )) $w"; done | sort -n | tail -n 1 | cut -d' ' -f2; }
waitwin() { local w; for _ in $(seq 60); do w=$(bigwin "$@"); if [ -n "$w" ]; then echo "$w"; return 0; fi; sleep 1; done; echo 'window not found' >&2; return 1; }
cat > vimrc <<'V'
set nocompatible encoding=utf-8 nomore noswapfile
let s:here = expand('<sfile>:p:h')
let &runtimepath = s:here . '/ultisnips-3.2,' . &runtimepath
let g:UltiSnipsSnippetDirectories = [s:here . '/case-snippets']
filetype plugin on
syntax on
set guifont=DejaVu\ Sans\ Mono\ 15 guioptions=m columns=40 lines=13
set laststatus=2 guicursor+=a:blinkon0
V
gvim -f -u vimrc -U NONE -i NONE -n --servername DEX hello.snippets -c 'belowright new greeting.txt' -c 'set filetype=fixture' >/dev/null 2>&1 &
PID=$!; trap 'kill $PID 2>/dev/null || true' EXIT
W=$(waitwin --class gvim)
ok=0; for _ in $(seq 30); do
  if [ "$(timeout 10 gvim --servername DEX --remote-expr 1 2>/dev/null || true)" = 1 ]; then ok=1; break; fi; sleep 1; done
[ "$ok" = 1 ]
xdotool windowfocus "$W" 2>/dev/null || true
xdotool type --delay 80 'ihello'; xdotool key Tab
sleep 3
got=$(timeout 10 gvim --servername DEX --remote-expr 'getline(1)')
[ "$got" = 'Hello, World!' ] || { echo "first line: [$got]"; timeout 10 gvim --servername DEX --remote-expr 'execute("messages")'; timeout 10 gvim --servername DEX --remote-expr 'has("python3")'; exit 1; }
import -window "$W" "$OUT/$N.png"; mogrify -strip "$OUT/$N.png"
gvim --version > ver.txt
{ sed -n '1,2p' ver.txt; echo 'UltiSnips 3.2'; sha256sum ultisnips.tar.gz
  echo "sample sha256 $(sha256sum < hello.snippets | cut -d' ' -f1)"
  echo 'other downloads: Ubuntu 24.04 packages, verified by apt signatures'; } > "$OUT/$N.txt"
