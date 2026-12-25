#!/usr/bin/env bash
# #072 Blueprint: blueprint-compiler 0.12.0-1 and GTK 4.14 from Ubuntu 24.04. The recorded test used a compiler source snapshot with GTK 4.14.5
# Terms of the picture: Blueprint compiler (James Westman, LGPL-3.0-or-later), shown with GTK 4 (GNOME, LGPL-2.1-or-later). Window symbol: Adwaita icon theme, GNOME Project, CC BY-SA 3.0.
set -euo pipefail
S="$PWD/examples/#072 Blueprint/hello.blp"
W=$(mktemp -d); mkdir -p "$OUT"
P=
trap 'kill $P 2>/dev/null || true' EXIT
sudo apt-get update -qq
sudo apt-get install -y -qq --no-install-recommends blueprint-compiler gir1.2-gtk-4.0 libgtk-4-1 python3-gi >/dev/null
/usr/bin/blueprint-compiler compile --output "$W/hello.ui" "$S"
cat > "$W/host.py" <<'EOF'
import sys
import gi
gi.require_version("Gtk", "4.0")
from gi.repository import GLib, Gtk
Gtk.init()
label = Gtk.Builder.new_from_file(sys.argv[1]).get_object("greeting")
assert label.get_label() == "Hello, World!"
window = Gtk.Window(title="Blueprint", default_width=300, default_height=180)
window.set_child(label)
window.present()
print("GTK %d.%d.%d" % (Gtk.get_major_version(), Gtk.get_minor_version(), Gtk.get_micro_version()), flush=True)
GLib.MainLoop().run()
EOF
# GTK_CSD=1: on X11 GTK 4 draws its own header bar only when asked
GTK_CSD=1 GDK_BACKEND=x11 GSK_RENDERER=cairo GDK_SCALE=2 GTK_A11Y=none GSETTINGS_BACKEND=memory /usr/bin/python3 -I "$W/host.py" "$W/hello.ui" >"$W/gtk.txt" 2>"$W/err.log" & P=$!
ID=; for i in $(seq 1 60); do ID=$(xdotool search --onlyvisible --name '^Blueprint$' 2>/dev/null | tail -n 1 || true); [ -n "$ID" ] && break; sleep 1; done
[ -n "$ID" ] || { echo 'No GTK window'; tail -n 20 "$W/err.log"; exit 1; }
sleep 2
import -window "$ID" "$OUT/072.png"
[ "$(identify -format '%k' "$OUT/072.png")" -gt 3 ] || { echo 'Empty picture'; exit 1; }
{ echo "blueprint-compiler $(/usr/bin/blueprint-compiler --version)"
  cat "$W/gtk.txt"
  dpkg-query -W blueprint-compiler libgtk-4-1 gir1.2-gtk-4.0 python3-gi
  echo "sample sha256: $(sha256sum < "$S" | cut -d' ' -f1)"
  for p in blueprint-compiler libgtk-4-1; do apt-cache show "$p=$(dpkg-query -W -f='${Version}' $p)" > "$W/a.txt"; echo "$p deb $(grep -m1 '^SHA256:' "$W/a.txt")"; done; } > "$OUT/072.txt"
test -s "$OUT/072.png"
