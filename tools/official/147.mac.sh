# runner: macos-15-intel
# #147 Cycript: the author's official package 0.9.594 for the Mac (GPL-3.0 and AGPL-3.0), on an Intel Mac
. "$(dirname "$0")/lib.sh"
sample hello.cy; sw_vers | xargs; uname -m
curl -fsSL --retry 3 --max-time 180 -o c.zip https://cache.saurik.com/cycript/mac/cycript_0.9.594.zip; shasum -a 256 c.zip; mkdir c; ( cd c && unzip -q ../c.zip )
echo "greeting known to Cycript's own list of C functions: $(sqlite3 c/Cycript.lib/libcycript.db "select code from cache where name='puts' and system=511")"
show() { "$@" 2>&1 | head -c 1800; echo "[exit code ${PIPESTATUS[0]}]"; }
echo '=== the package as it is'; show c/cycript "$D/hello.cy"
F=/System/Library/Frameworks; ls -l $F/Ruby.framework/Versions/*/usr/lib $F/Python.framework/Versions 2>&1 | head -20 || true
can() { python3 -c "import ctypes, sys; ctypes.CDLL(sys.argv[1])" "$1" 2>/dev/null && echo "loads: $1" || echo "missing: $1"; }
for l in $F/Ruby.framework/Versions/2.0/usr/lib/libruby.2.0.0.dylib $F/Ruby.framework/Versions/2.6/usr/lib/libruby.2.6.dylib $F/Python.framework/Versions/2.7/Python \
  $F/JavaScriptCore.framework/Versions/A/JavaScriptCore /usr/lib/libstdc++.6.dylib /usr/lib/libffi.dylib /usr/lib/libncurses.5.4.dylib; do can $l; done
echo '=== with Python 2.7.18 from python.org, for the library that macOS no longer has'
curl -fsSL --retry 3 --max-time 180 -o p.pkg https://www.python.org/ftp/python/2.7.18/python-2.7.18-macosx10.9.pkg; shasum -a 256 p.pkg; sudo installer -pkg p.pkg -target / | tail -1
show c/cycript "$D/hello.cy"
echo '=== and with the Ruby 2.6 of macOS in place of its Ruby 2.0'
cp -R c d; for f in cycript-apl libcycript.dylib; do lipo d/Cycript.lib/$f -thin x86_64 -output t; mv t d/Cycript.lib/$f; chmod 755 d/Cycript.lib/$f
  install_name_tool -change $F/Ruby.framework/Versions/2.0/usr/lib/libruby.2.0.0.dylib $F/Ruby.framework/Versions/2.6/usr/lib/libruby.2.6.dylib \
    -change $F/Python.framework/Versions/2.7/Python /Library/Frameworks/Python.framework/Versions/2.7/Python d/Cycript.lib/$f 2>&1 | grep -v 'invalidate the code signature' || true
  codesign -f -s - d/Cycript.lib/$f; done
show d/cycript "$D/hello.cy"; d/cycript "$D/hello.cy" > out.txt 2> err.txt || true
same "$(cat out.txt)" 'Hello, World!'
sed 's/World!";/World!;/' "$D/hello.cy" > bad.cy; echo '=== broken copy'; show d/cycript bad.cy; d/cycript bad.cy 2>/dev/null | grep -q Hello && exit 1; echo "PASS: no greeting from the broken copy"
