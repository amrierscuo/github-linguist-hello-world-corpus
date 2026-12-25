#!/usr/bin/env bash
# #638 SRecode Template: GNU Emacs 29.3 (Ubuntu emacs-gtk 1:29.3+1-1ubuntu2) with built-in SRecode
# Terms of the picture: GNU Emacs 29.3 with its built-in SRecode, Free Software Foundation and contributors, GPL-3.0-or-later
set -euo pipefail
N=638; F="examples/#638 SRecode Template/hello.srt"; mkdir -p "$OUT"; T=$(mktemp -d)
sudo apt-get update -qq
sudo DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends emacs-gtk emacs-el fonts-dejavu-core >/dev/null
cp "$F" "$T/hello.srt"; cmp "$F" "$T/hello.srt"; cd "$T"

bigwin() { (xdotool search --onlyvisible "$1" "$2" 2>/dev/null || true) | while read -r w; do
  g=$(xdotool getwindowgeometry --shell "$w" 2>/dev/null) || continue
  echo "$(( $(sed -n 's/^WIDTH=//p' <<<"$g") * $(sed -n 's/^HEIGHT=//p' <<<"$g") )) $w"; done | sort -n | tail -n 1 | cut -d' ' -f2; }
waitwin() { local w; for _ in $(seq 60); do w=$(bigwin "$@"); if [ -n "$w" ]; then echo "$w"; return 0; fi; sleep 1; done; echo 'window not found' >&2; return 1; }

cat > show.el <<'E'
;;; -*- lexical-binding: t; -*-
(require 'semantic)
(require 'srecode/compile)
(require 'srecode/insert)
(tool-bar-mode -1) (scroll-bar-mode -1) (blink-cursor-mode -1)
(setq ring-bell-function 'ignore)
(defun dex-show ()
  (semantic-mode 1)
  (srecode-compile-file (expand-file-name "hello.srt"))
  (find-file "hello.srt")
  (delete-other-windows)
  (select-window (split-window-below -5))
  (switch-to-buffer (get-buffer-create "greeting.txt"))
  (text-mode)
  (srecode-insert "file:greeting")
  (set-frame-size (selected-frame) 42 17)
  (write-region (point-min) (point-max) "rendered.txt" nil 'silent)
  (message nil)
  (redisplay t))
(run-with-timer 1 nil #'dex-show)
E
HOME="$T" emacs -Q -fn 'DejaVu Sans Mono-14' -g 42x17 -l show.el >/dev/null 2>&1 &
PID=$!; trap 'kill $PID 2>/dev/null || true' EXIT
waitwin --class emacs >/dev/null
for _ in $(seq 40); do [ -s rendered.txt ] && break; sleep 1; done
grep -q 'Hello, World!' rendered.txt
W=$(bigwin --class emacs)
xdotool windowfocus "$W" 2>/dev/null || true
sleep 3
import -window "$W" "$OUT/$N.png"; mogrify -strip "$OUT/$N.png"
{ emacs --version | head -n 1; dpkg-query -W emacs-gtk
  echo "sample sha256 $(sha256sum < hello.srt | cut -d' ' -f1)"
  echo 'downloads: Ubuntu 24.04 packages, verified by apt signatures'; } > "$OUT/$N.txt"
