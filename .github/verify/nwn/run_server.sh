#!/usr/bin/env bash
# usage: run_server.sh <server folder> <module.mod> <text expected in the log> <output folder>
set -uo pipefail
bin=$(realpath "$1/bin/linux-x86"); mod=$2; want=$3; out=$4; name=$(basename "$mod" .mod)
home=$(mktemp -d); mkdir -p "$home/modules" "$out"; cp "$mod" "$home/modules/"
cd "$bin" || exit 2
# Private server, no players: the module's load event is all that is needed.
tail -f /dev/null | ./nwserver-linux -userdirectory "$home" -module "$name" -publicserver 0 -maxclients 1 -port 5121 -interactive > "$out/$name.console.txt" 2>&1 &
for _ in $(seq 180); do
  grep -rqF -- "$want" "$home"/logs.0 2>/dev/null && break
  pgrep -x nwserver-linux > /dev/null || { sleep 2; break; }
  sleep 1
done
pkill -x nwserver-linux; pkill -x -f 'tail -f /dev/null'
cat "$home"/logs.0/nwserverLog1.txt > "$out/$name.log.txt" 2>/dev/null
cat "$home"/logs.0/nwserverError1.txt > "$out/$name.error.txt" 2>/dev/null
echo "=== $name log"; cat "$out/$name.log.txt"; echo "=== $name errors"; cat "$out/$name.error.txt"
grep -qF -- "$want" "$out/$name.log.txt"
