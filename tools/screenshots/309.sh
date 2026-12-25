#!/usr/bin/env bash
# #309 ImHex Pattern Language: ImHex 1.38.1 (the evidence used the pattern library of the same version)
# Terms of the picture: ImHex 1.38.1 by WerWolv and contributors, GPL-2.0-only; icons: VS Codicons CC BY 4.0, Blender icons CC BY-SA 4.0
set -euo pipefail
D="$PWD/examples/#309 ImHex Pattern Language"
W=$(mktemp -d)
pick(){ local best= area=0 id WINDOW X Y WIDTH HEIGHT SCREEN
  for id in $(xdotool search --onlyvisible --name "$1" 2>/dev/null || true); do
    WIDTH=0; HEIGHT=0; eval "$(xdotool getwindowgeometry --shell "$id" 2>/dev/null || true)"
    if [ $((WIDTH*HEIGHT)) -gt "$area" ]; then area=$((WIDTH*HEIGHT)); best=$id; fi
  done; echo "$best"; }
waitwin(){ local id; for _ in $(seq 60); do id=$(pick "$1"); if [ -n "$id" ]; then echo "$id"; return 0; fi; sleep 1; done; echo "window not found: $1" >&2; return 1; }

URL=https://github.com/WerWolv/ImHex/releases/download/v1.38.1/imhex-1.38.1-Ubuntu-24.04-x86_64.deb
curl -fsSL --retry 3 -o "$W/imhex.deb" "$URL"
echo "8e6a34efe6ca07c7c466e6bb4d9142db7a46305a600d91cac86a196d2edeb83e  $W/imhex.deb" | sha256sum -c -
sudo apt-get update -qq
chmod 755 "$W"; sudo apt-get install -y -qq "$W/imhex.deb" libgl1 libgl1-mesa-dri libglx-mesa0 >/dev/null
cp "$D/hello.txt" "$D/hello.hexpat" "$W/"; cd "$W"

# ImHex's own settings file: network and server contact off, no tips, no achievement pop-ups,
# no pattern suggestions, and the introduction pages marked as already seen for this version
export XDG_CONFIG_HOME="$W/config" XDG_DATA_HOME="$W/data"
mkdir -p "$XDG_CONFIG_HOME/imhex/config" "$XDG_DATA_HOME"
cat > "$XDG_CONFIG_HOME/imhex/config/settings.json" <<'JSON'
{
  "hex.builtin.setting.general": {
    "hex.builtin.setting.general.prev_launch_version": "1.38.1",
    "hex.builtin.setting.general.network_interface": false,
    "hex.builtin.setting.general.server_contact": 0,
    "hex.builtin.setting.general.upload_crash_logs": false,
    "hex.builtin.setting.general.show_tips": false,
    "hex.builtin.setting.general.auto_load_patterns": false
  },
  "hex.builtin.setting.interface": {
    "hex.builtin.setting.interface.achievement_popup": false,
    "hex.builtin.setting.interface.language": "en-US"
  }
}
JSON
# a wider screen than usual: the columns with the text need more room
Xvfb :98 -noreset -screen 0 1760x800x24 >/dev/null 2>&1 & X=$!; export DISPLAY=:98
for _ in $(seq 20); do xdpyinfo >/dev/null 2>&1 && break; sleep 0.5; done
export LIBGL_ALWAYS_SOFTWARE=1 GDK_BACKEND=x11
unset WAYLAND_DISPLAY || true

imhex --open "$W/hello.txt" >"$W/log" 2>&1 & P=$!
WIN=$(waitwin 'hello\.txt')
xdotool windowmove "$WIN" 0 0; xdotool windowsize "$WIN" 1720 720; sleep 4
# documented option: a second call hands the pattern file to the running window and exits.
# (In one call the pattern would arrive before the data file is open.) Repeating it is harmless.
timeout 40 imhex --pattern "$W/hello.hexpat" >>"$W/log" 2>&1 || true
sleep 4
timeout 40 imhex --pattern "$W/hello.hexpat" >>"$W/log" 2>&1 || true
sleep 8
# the window may use a visual with transparency, so take its rectangle from the screen
xdotool windowmove "$WIN" 0 0; sleep 1
import -window root "$W/screen.png"
convert "$W/screen.png" -crop 1720x720+0+0 +repage -alpha off "$OUT/309.png"
{ timeout 40 imhex --version-short 2>/dev/null | tail -1 || true; dpkg-query -W 2>/dev/null | grep -i '^imhex' || true; sha256sum hello.hexpat hello.txt imhex.deb; echo "$URL"; } > "$OUT/309.txt"
kill "$P" "$X" 2>/dev/null || true
