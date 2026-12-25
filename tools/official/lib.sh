# shared by the scripts of this folder; $D is the sample's folder, $W an empty working folder
set -euo pipefail
sample() { ( cd "$D" && if command -v sha256sum >/dev/null; then sha256sum "$1"; else shasum -a 256 "$1"; fi ) | sed 's/^/sample sha256: /'; }
same() { if [ "$1" = "$2" ]; then echo "PASS: exactly the expected output"; else echo "UNEXPECTED OUTPUT"; exit 1; fi; }
refused() { if "$@"; then echo "CONTROL ACCEPTED, it should have been refused"; exit 1; else echo "PASS: broken copy refused, exit code $?"; fi; }
# -noreset: otherwise the server forgets the fonts and keys set by one program as soon as that program ends
screen() { Xvfb "$1" -noreset -screen 0 "${2:-900x300x24}" >/dev/null 2>&1 & XPID=$!; export DISPLAY=$1; trap 'kill $XPID 2>/dev/null || true' EXIT; for _ in $(seq 20); do xdpyinfo >/dev/null 2>&1 && break; sleep 0.5; done; }
