#!/usr/bin/env bash
# #619 RobotFramework: Robot Framework 7.5
# Terms of the picture: Test log written by Robot Framework 7.5, Apache-2.0. Icons: Open Iconic, (c) 2014 Waybury, MIT. Robot Framework® and its visual identity are registered trademarks of the Robot Framework ry (Robot Framework Foundation), used with permission.
set -euo pipefail
OUT=$(realpath "$OUT"); W=$(mktemp -d); S="$PWD/examples/#619 RobotFramework"
A=robotframework-7.5-py3-none-any.whl
curl -fsSL --retry 3 --max-time 120 -o "$W/$A" "https://files.pythonhosted.org/packages/c7/f1/3075460f0a0d3ac52aa607a843860a61ac578b51d80a0980ebf5e30486bc/$A"
echo "5a194db36524604fafa1da89adebc837db9a95adf15ffd746e09ce98251e6c68  $W/$A" | sha256sum -c -
python3 -m venv "$W/venv"
"$W/venv/bin/pip" install -q --no-index --disable-pip-version-check "$W/$A"
mkdir "$W/run"; cp "$S/hello.robot" "$W/run/"; cd "$W/run"
# --expandkeywords is the documented option that opens the matching step in the log
timeout 60 "$W/venv/bin/python" -m robot --outputdir build --report NONE --expandkeywords "name:BuiltIn.Set Variable" hello.robot
# only the test box: the suite box above it would show the path of the runner
node "$SHOT" "file://$W/run/build/log.html" "$OUT/619.png" 660 700 2 4 "#s1-t1" "#s1-t1-k1 .message"
{ "$W/venv/bin/python" -m robot --version || true; sha256sum hello.robot; ( cd "$W" && sha256sum "$A" ); } > "$OUT/619.txt"
identify "$OUT/619.png"
