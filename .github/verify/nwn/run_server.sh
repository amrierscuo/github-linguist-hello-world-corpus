#!/usr/bin/env bash
# usage: run_server.sh <server folder> <module.mod> <text expected in the log> <output folder> [text that ends the wait]
set -uo pipefail
bin=$(realpath "$1/bin/linux-x86"); mod=$2; want=$3; out=$4; mark=${5:-$3}; name=$(basename "$mod" .mod)
home=$(mktemp -d); mkdir -p "$home/modules" "$out"; cp "$mod" "$home/modules/"
cd "$bin" || exit 2
# Private server, no players: the module's load event is all that is needed.
tail -f /dev/null | ./nwserver-linux -userdirectory "$home" -module "$name" -publicserver 0 -maxclients 1 -port 5121 -interactive > "$out/$name.console.txt" 2>&1 &
pid=$!
for _ in $(seq 180); do
  grep -rqF -- "$mark" "$home"/logs.0 2>/dev/null && break
  kill -0 "$pid" 2>/dev/null || { echo "server ended by itself"; break; }
  sleep 1
done
kill "$pid" 2>/dev/null; pkill -x -f 'tail -f /dev/null'; wait "$pid" 2>/dev/null
cat "$home"/logs.0/nwserverLog1.txt > "$out/$name.log.txt" 2>/dev/null
cat "$home"/logs.0/nwserverError1.txt > "$out/$name.error.txt" 2>/dev/null
echo "=== $name log"; cat "$out/$name.log.txt"; echo "=== $name errors"; cat "$out/$name.error.txt"
grep -qF -- "$want" "$out/$name.log.txt"
