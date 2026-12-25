/* compose KEYSYM...: gives key presses to libX11's own input method and prints the text it composes */
#include <X11/Xlib.h>
#include <X11/Xutil.h>
#include <locale.h>
#include <stdio.h>
#include <string.h>

int main(int argc, char **argv) {
  if (!setlocale(LC_ALL, "") || !XSupportsLocale() || !XSetLocaleModifiers("@im=none")) { puts("locale not supported"); return 3; }
  Display *d = XOpenDisplay(NULL);
  if (!d) { puts("no display"); return 3; }
  Window w = XCreateSimpleWindow(d, DefaultRootWindow(d), 0, 0, 50, 50, 0, 0, 0);
  XIM im = XOpenIM(d, NULL, NULL, NULL);
  if (!im) { puts("no input method"); return 3; }
  XIC ic = XCreateIC(im, XNInputStyle, XIMPreeditNothing | XIMStatusNothing, XNClientWindow, w, XNFocusWindow, w, NULL);
  if (!ic) { puts("no input context"); return 3; }
  XSetICFocus(ic);
  printf("locale %s, keys:", setlocale(LC_ALL, NULL));
  for (int i = 1; i < argc; i++) printf(" %s", argv[i]);
  puts("");
  int found = 0;
  for (int i = 1; i < argc; i++) {
    KeyCode code = XKeysymToKeycode(d, XStringToKeysym(argv[i]));
    if (!code) { printf("no key for %s\n", argv[i]); return 3; }
    XEvent e; memset(&e, 0, sizeof e);
    e.xkey.type = KeyPress; e.xkey.display = d; e.xkey.window = w; e.xkey.root = DefaultRootWindow(d); e.xkey.keycode = code; e.xkey.same_screen = True;
    if (!XFilterEvent(&e, None)) continue;         /* not part of a sequence */
    while (XPending(d)) {                          /* a finished sequence comes back as a key press with key code 0 */
      XEvent r; XNextEvent(d, &r);
      if (r.type != KeyPress || r.xkey.keycode != 0) continue;
      char text[256]; KeySym sym; Status st; int n = Xutf8LookupString(ic, &r.xkey, text, sizeof text - 1, &sym, &st);
      if (n > 0) { text[n] = 0; printf("composed: %s\n", text); found = 1; }
    }
  }
  if (!found) puts("composed: nothing");
  return found ? 0 : 1;
}
