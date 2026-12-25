# minutes: 22
# #613 RenderScript: the script writes to Android's system log
. "$(dirname "$0")/lib.sh"; . "$(dirname "$0")/android.sh"
sample hello.rs; cp "$D/hello.rs" .
app hello.rs <<'END'
package org.corpus.greeting;
import android.app.Activity; import android.os.Bundle; import android.renderscript.RenderScript; import android.util.Log;
public class Main extends Activity {
  @Override protected void onCreate(Bundle state) {
    super.onCreate(state);
    RenderScript rs = RenderScript.create(this);
    new ScriptC_hello(rs).invoke_hello(); rs.finish();
    Log.i("Greeting", "end of the app");
  }
}
END
sed 's/World!", 0);/World!", 0)/' hello.rs > bad.rs; mkdir -p b/raw b/gen; refused rscc b bad.rs
emulator; start
grep -q 'RenderScript *: Hello, World!' log.txt && echo "PASS: rsDebug wrote the greeting to the system log"
