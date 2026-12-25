# #397 Logos: Theos with its Logos preprocessor (GPL-3.0), Apple's clang and the iOS Simulator of Xcode
. "$(dirname "$0")/lib.sh"
sample hello.xm
xcodebuild -version | xargs; sw_vers | xargs
git clone -q --filter=blob:none https://github.com/theos/theos.git; git -C theos checkout -q e39f635934305093c4eccb54a0ad047bd40f47d2
git -C theos submodule -q update --init --recursive; echo "Theos $(git -C theos rev-parse --short HEAD), Logos $(git -C theos/vendor/logos rev-parse --short HEAD)"
export THEOS=$PWD/theos
tweak() { # FOLDER: builds FOLDER/hello.xm as a tweak for the simulator, with an ad-hoc signature
  cat > "$1/Makefile" <<'END'
TARGET := simulator:clang:latest:15.0
ARCHS := arm64
include $(THEOS)/makefiles/common.mk
TWEAK_NAME := hello
hello_FILES := hello.xm
include $(THEOS_MAKE_PATH)/tweak.mk
END
  make -C "$1" TARGET_CODESIGN_FLAGS='--sign -' 2>&1 | sed 's/\x1b\[[0-9;]*m//g' | tail -25; lib=$(find "$W/$1/.theos/obj" -name hello.dylib -not -path '*/arm64/*' | head -1); [ -f "$lib" ]; }
mkdir t; cp "$D/hello.xm" t; tweak t; file "$lib" | sed "s|$W/||"; nm "$lib" | grep -i 'logos' || true
id=$(xcrun simctl list devices available -j | python3 -c "import json,sys; d=json.load(sys.stdin)['devices']; print(next(x['udid'] for k in sorted(d, reverse=True) if '.iOS-' in k for x in d[k] if 'iPhone' in x['name']))")
xcrun simctl list devices available | grep "$id" | sed "s/($id)//"
xcrun simctl boot "$id"; xcrun simctl bootstatus "$id" -b | tail -1
app() { # NAME: opens the Settings app of the simulator for a while and keeps what it writes
  xcrun simctl launch --terminate-running-process --console-pty "$id" com.apple.Preferences > "$1.txt" 2>&1 & p=$!
  sleep 25; xcrun simctl terminate "$id" com.apple.Preferences || true; wait $p || true; echo "--- $1: lines of the app with the greeting"; grep -F 'Hello, World!' "$1.txt" | tr -d '\r' || echo "(none)"; }
SIMCTL_CHILD_DYLD_INSERT_LIBRARIES=$lib app with
app without
echo "--- system log of the simulator"; xcrun simctl spawn "$id" log show --last 3m --style compact --predicate 'eventMessage == "Hello, World!"' | tail -3
grep -qF 'Hello, World!' with.txt && echo "PASS: the tweak wrote the greeting inside the Settings app"
grep -qF 'Hello, World!' without.txt && exit 1; echo "PASS: no greeting without the tweak"
mkdir c1; sed '$d' "$D/hello.xm" > c1/hello.xm; refused tweak c1
xcrun simctl shutdown "$id"
