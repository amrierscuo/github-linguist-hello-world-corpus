# minutes: 14
# #515 Oz: the programming interface of Mozart 2.0.1 (official package, BSD-2-Clause) in Emacs: a file is opened and its buffer fed to the compiler
. "$(dirname "$0")/lib.sh"
sample hello.oz
sudo apt-get install -y -qq tcl8.6 tk8.6 tcl8.6-dev tk8.6-dev g++ emacs-gtk openbox >/dev/null
curl -fsSL --retry 3 --max-time 120 -o mozart2.deb https://github.com/mozart/mozart2/releases/download/v2.0.1/mozart2-2.0.1-x86_64-linux.deb
echo "e9a956a43246cac61073d9bb5b6e5d35beeb256df124aa161137fa1636cc9e53  mozart2.deb" | sha256sum -c -
dpkg-deb -x mozart2.deb dist; export OZHOME="$W/dist/usr" PATH="$W/dist/usr/bin:$PATH"
# the package was built for Tcl/Tk 8.5: Mozart's own small ozwish is rebuilt from the same tag with Tcl/Tk 8.6
curl -fsSL --retry 3 --max-time 60 -o unixmain.cc https://raw.githubusercontent.com/mozart/mozart2/v2.0.1/wish/unixmain.cc
g++ -O1 -fpermissive -w -DUSE_INTERP_RESULT=1 -I/usr/include/tcl8.6 -o ozwish.new unixmain.cc -ltk8.6 -ltcl8.6 -lX11 -lpthread
install -m755 ozwish.new "$OZHOME/bin/ozwish"
emacs --version | head -1; ls "$OZHOME/share/mozart/elisp"
screen :97 1200x760x24; openbox >/dev/null 2>&1 &
sleep 2
# opi NAME: opens NAME.oz as the oz command does, feeds the buffer (C-. C-b) and saves what the windows and the two Oz buffers show.
# view.oz, fed first, only sets the size of the Browser window and of its letters, for the picture
printf '%s\n' '{Browser.object option(special xSize:460 ySize:220)}' '{Browser.object option(layout size:24)}' > view.oz
opi() {
  cat > "$1.el" <<END
(setq inhibit-startup-screen t make-backup-files nil)
(run-with-timer 12 nil (lambda () (oz-feed-file "$W/view.oz")))
(run-with-timer 18 nil (lambda () (with-current-buffer "$1.oz" (oz-feed-buffer))))
(run-with-timer 36 nil (lambda ()
  (dolist (b '("*Oz Compiler*" "*Oz Emulator*"))
    (when (get-buffer b) (with-current-buffer b (append-to-file (concat "--- " b "\n" (buffer-string) "\n") nil "$W/$1.txt"))))
  (let ((kill-emacs-hook nil) (kill-emacs-query-functions nil)) (kill-emacs))))
END
  echo "=== $1.oz: $(cat "$1.oz")"
  timeout 100 oz "$1.oz" -l "$W/$1.el" > "$1.log" 2>&1 & e=$!
  sleep 30; import -window root "$OUT/515-$1-screen.png"; id=$(xdotool search --onlyvisible --name '^Oz Browser$' | head -1) || true
  if [ -n "$id" ]; then import -window "$id" +repage "$OUT/515-$1.png"; echo "the Browser window is open"; else echo "no Browser window"; fi
  wait $e || echo "emacs ended with $?"; cat "$1.txt"; pkill -f OPI.ozf || true; sleep 1; }
cp "$D/hello.oz" .
echo '{Browse "Hello, World!"}' > former.oz
echo "{Browse 'Hello, World!'" > bad.oz
for n in hello former bad; do opi $n; done
grep -q 'accepted' hello.txt && [ -f "$OUT/515-hello.png" ] && echo "PASS: the compiler accepted the sample and the Browser window opened"
grep -q 'parse error' bad.txt && grep -q 'rejected' bad.txt && echo "PASS: broken copy refused"
