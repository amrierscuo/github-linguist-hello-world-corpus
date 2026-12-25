#!/usr/bin/env bash
# #026 Alloy: Alloy 6.2.0 (same JAR and SHA-256 as the evidence file), SAT4J
# Terms of the picture: Alloy Analyzer 6.2.0 visualizer, (c) 2006-2009 Felix Chang and the Alloy contributors, MIT License
set -eo pipefail
SRC="$PWD/examples/#026 Alloy/hello.als"
W="$(mktemp -d)"; cp "$SRC" "$W/hello.als"; cd "$W"
echo "20c83474e5a4f40d263462449aa71abc8b3b84f0a026114cb1dac3aa3a40233e  hello.als" | sha256sum -c -
JAVA="${JAVA_HOME_21_X64:-$JAVA_HOME}/bin/java"
sudo apt-get update -qq
sudo apt-get install -y -qq libxtst6 libxi6 libxrender1 >/dev/null
curl -fsSL --retry 3 --max-time 120 -o alloy-6.2.0.jar https://repo.maven.apache.org/maven2/org/alloytools/org.alloytools.alloy.dist/6.2.0/org.alloytools.alloy.dist-6.2.0.jar
echo "6037cbeee0e8423c1c468447ed10f5fcf2f2743a2ffc39cb1c81f2905c0fdb9d  alloy-6.2.0.jar" | sha256sum -c -

# Theme file of the visualizer: only its own documented "fontsize" setting
printf '<?xml version="1.0"?>\n<alloy>\n<view fontsize="24"/>\n</alloy>\n' > big.thm

# Small host: solve the first command of the unchanged model, open the program's own visualizer window
cat > Shot.java <<'EOF'
import java.awt.EventQueue;
import edu.mit.csail.sdg.alloy4.A4Reporter;
import edu.mit.csail.sdg.alloy4.OurAntiAlias;
import edu.mit.csail.sdg.alloy4viz.VizGUI;
import edu.mit.csail.sdg.ast.Command;
import edu.mit.csail.sdg.parser.CompModule;
import edu.mit.csail.sdg.parser.CompUtil;
import edu.mit.csail.sdg.translator.A4Options;
import edu.mit.csail.sdg.translator.A4Solution;
import edu.mit.csail.sdg.translator.TranslateAlloyToKodkod;
import kodkod.engine.satlab.SATFactory;
class Shot {
  public static void main(String[] a) throws Exception {
    CompModule world = CompUtil.parseEverything_fromFile(A4Reporter.NOP, null, a[0]);
    A4Options o = new A4Options();
    o.solver = SATFactory.get("sat4j");
    o.originalFilename = a[0];
    Command c = world.getAllCommands().get(0);
    A4Solution s = TranslateAlloyToKodkod.execute_command(A4Reporter.NOP, world.getAllReachableSigs(), c, o);
    if (!s.satisfiable()) throw new IllegalStateException("no instance");
    s.writeXML(a[1], world.getAllFunc());
    EventQueue.invokeLater(() -> {
      OurAntiAlias.enableAntiAlias(true);
      VizGUI v = new VizGUI(false, a[1], null);
      v.loadThemeFile(a[2]);
      v.getFrame().setBounds(40, 40, 640, 440);
    });
  }
}
EOF
"$JAVA" -Dorg.slf4j.simpleLogger.defaultLogLevel=error -cp alloy-6.2.0.jar Shot.java "$W/hello.als" "$W/instance.xml" "$W/big.thm" > run.log 2>&1 &
PID=$!; trap 'kill $PID 2>/dev/null || true' EXIT
ID=""
for i in $(seq 1 60); do
  ID="$(xdotool search --onlyvisible --name 'showGreeting' 2>/dev/null | head -n1 || true)"
  [ -n "$ID" ] && break; sleep 1
done
[ -n "$ID" ] || { echo 'visualizer window not found'; tail -n 20 run.log; exit 1; }
sleep 3
xdotool windowraise "$ID"; sleep 1
import -window "$ID" +repage "$OUT/026.png"
[ "$(identify -format '%k' "$OUT/026.png")" -gt 20 ] || { echo 'picture looks blank'; exit 1; }
{ echo "Alloy $("$JAVA" -jar alloy-6.2.0.jar version 2>/dev/null | tail -n1)"; sha256sum hello.als alloy-6.2.0.jar; } > "$OUT/026.txt"
