#!/usr/bin/env bash
# run.sh [NNN ...]: runs unchanged main samples with the official or reference tool of their language or format, one script each.
# Each script prints the tool's version, the sample's SHA-256, the output and a control with a broken copy. run.sh always ends with 0.
set -uo pipefail
here=$(cd "$(dirname "$0")" && pwd); root=$(cd "$here/../.." && pwd)
export OUT="$RUNNER_TEMP/official"; mkdir -p "$OUT"
if [ "$(uname)" = Linux ]; then
  end=.sh
  sudo apt-get update -qq
  sudo DEBIAN_FRONTEND=noninteractive apt-get install -y -qq figlet xfonts-utils x11-apps x11-utils x11-xserver-utils xpmutils xvfb xdotool imagemagick markdown cmark emacs-nox lhasa libx11-dev >/dev/null
else end=.mac.sh; fi
[ $# -gt 0 ] || set -- $(cd "$here" && ls [0-9][0-9][0-9]$end | cut -c1-3)
for id in "$@"; do
  D=$(ls -d "$root/examples/#$id "*); W=$(mktemp -d); export D W; limit=
  # ten minutes for a script, or as many as its line "# minutes: N" says; macOS has no timeout command, there the job has its own limit
  if [ $end = .sh ]; then n=$(sed -n 's/^# minutes: //p' "$here/$id$end"); limit="timeout -k 20 $(( ${n:-10} * 60 ))"; fi
  echo "::group::$id $(basename "$D")"
  # on macOS a watchdog ends a script that hangs, after 17 minutes
  dog=; if [ $end = .mac.sh ]; then ( sleep 1020; pkill -f "official/$id$end"; pkill -f simctl; pkill -f xcodebuild ) >/dev/null 2>&1 & dog=$!; fi
  ( cd "$W" && $limit bash "$here/$id$end" ) 2>&1 | tee "$OUT/$id.log"; code=${PIPESTATUS[0]}
  [ -z "$dog" ] || { pkill -P "$dog" sleep; kill "$dog"; } 2>/dev/null
  echo "$code" > "$OUT/$id.code"; echo "::endgroup::"; echo "$id ended with $code"
done
exit 0
