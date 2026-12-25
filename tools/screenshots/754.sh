#!/usr/bin/env bash
# #754 Vim script: Vim 9.1.0016, Ubuntu package vim-gtk3 2:9.1.0016-1ubuntu7.22 (the evidence used the same Vim 9.1 base)
# Terms of the picture: gVim 9.1, Bram Moolenaar and the Vim contributors, Vim License
set -euo pipefail
N=754; F="examples/#754 Vim script/hello.vim"; mkdir -p "$OUT"; T=$(mktemp -d)
sudo apt-get update -qq
sudo DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends vim-gtk3 fonts-dejavu-core >/dev/null
cp "$F" "$T/hello.vim"; cmp "$F" "$T/hello.vim"; cd "$T"
bigwin() { (xdotool search --onlyvisible "$1" "$2" 2>/dev/null || true) | while read -r w; do
  g=$(xdotool getwindowgeometry --shell "$w" 2>/dev/null) || continue
  echo "$(( $(sed -n 's/^WIDTH=//p' <<<"$g") * $(sed -n 's/^HEIGHT=//p' <<<"$g") )) $w"; done | sort -n | tail -n 1 | cut -d' ' -f2; }
waitwin() { local w; for _ in $(seq 60); do w=$(bigwin "$@"); if [ -n "$w" ]; then echo "$w"; return 0; fi; sleep 1; done; echo 'window not found' >&2; return 1; }
cat > vimrc <<'V'
set nocompatible encoding=utf-8 nomore noswapfile
set guifont=DejaVu\ Sans\ Mono\ 15 guioptions=m columns=40 lines=12
set laststatus=2 number guicursor+=a:blinkon0
syntax on
V
gvim -f -u vimrc -U NONE -i NONE -n --servername DEX hello.vim >/dev/null 2>&1 &
PID=$!; trap 'kill $PID 2>/dev/null || true' EXIT
W=$(waitwin --class gvim)
ok=0; for _ in $(seq 30); do
  if [ "$(timeout 10 gvim --servername DEX --remote-expr 1 2>/dev/null || true)" = 1 ]; then ok=1; break; fi; sleep 1; done
[ "$ok" = 1 ]
xdotool windowfocus "$W" 2>/dev/null || true
timeout 10 gvim --servername DEX --remote-send ':source %<CR>'
sleep 2
import -window "$W" "$OUT/$N.png"; mogrify -strip "$OUT/$N.png"
timeout 10 gvim --servername DEX --remote-expr "execute('messages')" > messages.txt
grep -qx 'Hello, World!' messages.txt
gvim --version > ver.txt
{ sed -n '1,2p' ver.txt; dpkg-query -W vim-gtk3
  echo "sample sha256 $(sha256sum < hello.vim | cut -d' ' -f1)"
  echo 'downloads: Ubuntu 24.04 packages, verified by apt signatures'; } > "$OUT/$N.txt"
