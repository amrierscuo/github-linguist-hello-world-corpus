#!/usr/bin/env bash
# #799 YASnippet: GNU Emacs 29.3 (Ubuntu emacs-gtk 1:29.3+1-1ubuntu2) with YASnippet 0.14.0
# Terms of the picture: GNU Emacs 29.3 with YASnippet 0.14.0, Free Software Foundation and contributors, GPL-3.0-or-later
set -euo pipefail
N=799; F="examples/#799 YASnippet/hello.yasnippet"; mkdir -p "$OUT"; T=$(mktemp -d)
sudo apt-get update -qq
sudo DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends emacs-gtk fonts-dejavu-core >/dev/null
cp "$F" "$T/hello.yasnippet"; cmp "$F" "$T/hello.yasnippet"; cd "$T"
curl -fsSL --retry 3 -o yasnippet.el https://raw.githubusercontent.com/joaotavora/yasnippet/0.14.0/yasnippet.el
echo '67e43dacb4d782b30a939e91384cc403a21d5fe125a299c750fa26b365546bf4  yasnippet.el' | sha256sum -c -

bigwin() { (xdotool search --onlyvisible "$1" "$2" 2>/dev/null || true) | while read -r w; do
  g=$(xdotool getwindowgeometry --shell "$w" 2>/dev/null) || continue
  echo "$(( $(sed -n 's/^WIDTH=//p' <<<"$g") * $(sed -n 's/^HEIGHT=//p' <<<"$g") )) $w"; done | sort -n | tail -n 1 | cut -d' ' -f2; }
waitwin() { local w; for _ in $(seq 60); do w=$(bigwin "$@"); if [ -n "$w" ]; then echo "$w"; return 0; fi; sleep 1; done; echo 'window not found' >&2; return 1; }

cat > show.el <<'E'
;;; -*- lexical-binding: t; -*-
(tool-bar-mode -1) (scroll-bar-mode -1) (blink-cursor-mode -1)
(setq ring-bell-function 'ignore)
(load (expand-file-name "yasnippet.el") nil t)
(setq yas-verbosity 0)
(defun dex-show ()
  (find-file "hello.yasnippet")
  (yas-load-snippet-buffer 'text-mode)
  (delete-other-windows)
  (select-window (split-window-below))
  (switch-to-buffer (get-buffer-create "greeting.txt"))
  (text-mode)
  (yas-minor-mode 1)
  (insert "greeting")
  (yas-expand)
  (set-frame-size (selected-frame) 42 14)
  (write-region (point-min) (point-max) "rendered.txt" nil 'silent)
  (message nil)
  (redisplay t))
(run-with-timer 1 nil #'dex-show)
E
HOME="$T" emacs -Q -fn 'DejaVu Sans Mono-15' -g 42x14 -l show.el >/dev/null 2>&1 &
PID=$!; trap 'kill $PID 2>/dev/null || true' EXIT
waitwin --class emacs >/dev/null
for _ in $(seq 30); do [ -s rendered.txt ] && break; sleep 1; done
grep -qx 'Hello, World!' rendered.txt
W=$(bigwin --class emacs)
xdotool windowfocus "$W" 2>/dev/null || true
sleep 3
import -window "$W" "$OUT/$N.png"; mogrify -strip "$OUT/$N.png"
{ emacs --version | head -n 1; echo 'YASnippet 0.14.0'; sha256sum yasnippet.el
  echo "sample sha256 $(sha256sum < hello.yasnippet | cut -d' ' -f1)"
  echo 'other downloads: Ubuntu 24.04 packages, verified by apt signatures'; } > "$OUT/$N.txt"
