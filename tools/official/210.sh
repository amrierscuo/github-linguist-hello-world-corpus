# minutes: 22
# #210 Filterscript: the kernel fills a small buffer on Android; the app shows its bytes as text
. "$(dirname "$0")/lib.sh"; . "$(dirname "$0")/android.sh"
sample hello.fs; cp "$D/hello.fs" .
app hello.fs <<'END'
package org.corpus.greeting;
import android.app.Activity; import android.os.Bundle; import android.renderscript.*; import android.util.Log; import android.widget.TextView;
public class Main extends Activity {
  @Override protected void onCreate(Bundle state) {
    super.onCreate(state);
    RenderScript rs = RenderScript.create(this);
    Allocation out = Allocation.createSized(rs, Element.U8(rs), 13);
    new ScriptC_hello(rs).forEach_root(out);
    byte[] bytes = new byte[13]; out.copyTo(bytes); String text = new String(bytes);
    Log.i("Greeting", text);
    TextView view = new TextView(this); view.setTextSize(32); view.setPadding(48, 48, 48, 48); view.setText(text); setContentView(view);
  }
}
END
sed 's/default: return 0;/default: return 0/' hello.fs > bad.fs; mkdir -p b/raw b/gen; refused rscc b bad.fs
sed 's/uint32_t x) {/uint32_t x) { int *p = 0;/' hello.fs > pointer.fs; refused rscc b pointer.fs
emulator; start; adb exec-out screencap -p > "$OUT/210.png"
same "$(sed -n 's/^I\/Greeting *: //p' log.txt)" 'Hello, World!'
