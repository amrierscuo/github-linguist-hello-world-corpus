#!/usr/bin/env bash
# run.sh [NNN ...]: runs unchanged main samples with the official or reference tool of their language or format, one script each.
# Each script prints the tool's version, the sample's SHA-256, the output and a control with a broken copy. run.sh always ends with 0.
set -uo pipefail
here=$(cd "$(dirname "$0")" && pwd); root=$(cd "$here/../.." && pwd)
export OUT="$RUNNER_TEMP/official"; mkdir -p "$OUT"
if [ "$(uname)" = Linux ]; then
  end=.sh; limit='timeout -k 20 600'
  sudo apt-get update -qq
  sudo DEBIAN_FRONTEND=noninteractive apt-get install -y -qq figlet xfonts-utils x11-apps x11-utils x11-xserver-utils xpmutils xvfb xdotool imagemagick markdown cmark emacs-nox lhasa libx11-dev >/dev/null
else end=.mac.sh; limit=; fi
[ $# -gt 0 ] || set -- $(cd "$here" && ls [0-9][0-9][0-9]$end | cut -c1-3)
for id in "$@"; do
  D=$(ls -d "$root/examples/#$id "*); W=$(mktemp -d); export D W
  echo "::group::$id $(basename "$D")"
  ( cd "$W" && $limit bash "$here/$id$end" ) 2>&1 | tee "$OUT/$id.log"; code=${PIPESTATUS[0]}
  echo "$code" > "$OUT/$id.code"; echo "::endgroup::"; echo "$id ended with $code"
done
exit 0
