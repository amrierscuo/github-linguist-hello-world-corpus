#!/usr/bin/env bash
# #467 NetLogo: NetLogo 6.4.0 (official Linux 64-bit archive, same SHA-256 as the evidence file)
# Terms of the picture: NetLogo 6.4.0, (c) 1999-2023 Uri Wilensky, CCL, Northwestern University, GPL-2.0-or-later
set -eo pipefail
SRC="$PWD/examples/#467 NetLogo/hello.nlogo"
W="$(mktemp -d)"; cp "$SRC" "$W/hello.nlogo"; cd "$W"
echo "1ebf5482dfd46914f91094a67058dddc93d3102d2c1fd20de94191bf226bb8ae  hello.nlogo" | sha256sum -c -
JAVA="${JAVA_HOME_17_X64:-${JAVA_HOME_21_X64:-$JAVA_HOME}}/bin/java"
sudo apt-get update -qq
sudo apt-get install -y -qq libxtst6 libxi6 libxrender1 libgl1 >/dev/null
curl -fsSL --retry 3 --max-time 240 -o netlogo.tgz https://github.com/NetLogo/NetLogo/releases/download/v6.4.0/NetLogo-6.4.0-64.tgz
echo "8647223b4282e0be3e62dc9c45207f82410ba63dd2892b08af2940cbaa6ad1de  netlogo.tgz" | sha256sum -c -
tar -xzf netlogo.tgz
NL="$W/NetLogo-6.4.0-64"
[ -d "$NL/lib/app" ] || { echo 'unexpected archive layout'; ls; exit 1; }
EXT="$(find "$NL" -maxdepth 4 -type d -name extensions | head -n1)"
MOD="$(find "$NL" -maxdepth 4 -type d -name models | head -n1)"
NAT="$(find "$NL" -type d -name 'linux-amd64' | head -n1)"

# Official "controlling API" of NetLogo: start the full application, open the model, call its greet procedure
cat > Shot.java <<'EOF'
import java.awt.*;
import javax.swing.*;
import org.nlogo.app.App;
class Shot {
  static void resetSplits(Container c) {
    for (Component x : c.getComponents()) {
      if (x instanceof JSplitPane) ((JSplitPane) x).resetToPreferredSizes();
      if (x instanceof Container) resetSplits((Container) x);
    }
  }
  public static void main(String[] a) throws Exception {
    App.main(new String[] { a[0] });
    Thread.sleep(3000);
    EventQueue.invokeAndWait(() -> {
      JFrame f = (JFrame) App.app().getFrame();
      JMenuBar mb = f.getJMenuBar();
      for (int i = 0; i < mb.getMenuCount(); i++) {
        JMenu m = mb.getMenu(i);
        if (m == null || !"Zoom".equals(m.getText())) continue;
        for (int j = 0; j < m.getItemCount(); j++) {
          JMenuItem it = m.getItem(j);
          if (it != null && "Larger".equals(it.getText())) for (int k = 0; k < 3; k++) it.doClick(0);
        }
      }
      f.setBounds(30, 30, 720, 480);
      f.validate();
      resetSplits(f.getContentPane());
    });
    Thread.sleep(1000);
    App.app().command("greet");
    System.out.println("READY");
  }
}
EOF
( cd "$NL/lib/app" && exec "$JAVA" -Xmx1024m -Dfile.encoding=UTF-8 \
  --add-exports=java.base/java.lang=ALL-UNNAMED --add-exports=java.desktop/sun.awt=ALL-UNNAMED --add-exports=java.desktop/sun.java2d=ALL-UNNAMED \
  "-Dnetlogo.extensions.dir=$EXT" "-Dnetlogo.models.dir=$MOD" "-Djava.library.path=$NAT" \
  -cp "$NL/lib/app/*" "$W/Shot.java" "$W/hello.nlogo" ) > run.log 2>&1 &
PID=$!; trap 'kill $PID 2>/dev/null || true' EXIT
OK=""
for i in $(seq 1 60); do grep -q '^READY' run.log && { OK=1; break; }; sleep 1; done
[ -n "$OK" ] || { echo 'NetLogo did not finish the command'; tail -n 20 run.log; exit 1; }
sleep 2
ID="$(xdotool search --onlyvisible --name 'hello - NetLogo' 2>/dev/null | head -n1 || true)"
[ -n "$ID" ] || { echo 'NetLogo window not found'; exit 1; }
xdotool windowraise "$ID"; sleep 1
import -window "$ID" +repage "$OUT/467.png"
[ "$(identify -format '%k' "$OUT/467.png")" -gt 20 ] || { echo 'picture looks blank'; exit 1; }
{ "$JAVA" -cp "$NL/lib/app/*" org.nlogo.app.App --version 2>/dev/null; sha256sum hello.nlogo netlogo.tgz; } > "$OUT/467.txt"
