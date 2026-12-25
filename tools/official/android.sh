# shared by 210.sh and 613.sh: RenderScript's own compiler (build-tools 34.0.0 of the Android SDK), a small app around the sample, and
# Google's Android emulator with the Android 11 image of the Android Open Source Project. Only packages whose license is already accepted
# in GitHub's image are installed: sdkmanager gets no answers.
S=${ANDROID_HOME:?}; B=$S/build-tools/34.0.0; T=$S/cmdline-tools/latest/bin; IMAGE='system-images;android-30;default;x86_64'
# the compiler was built for an older Linux: Ubuntu 22.04's libncurses 5
for f in libtinfo5 libncurses5; do curl -fsSL --retry 3 --max-time 60 -o $f.deb "https://launchpad.net/ubuntu/+archive/primary/+files/${f}_6.3-2ubuntu0.4_amd64.deb"; done
printf '%s  %s\n' ced0914b02b9ea9b1a221c1d273eb454dbb2630a9a2976043044a99be5495a28 libtinfo5.deb 8f6b2c20b89e6e55bb3592cba2eab77fcb654a8f1485ed595bebc697863de9fc libncurses5.deb | sha256sum -c -
sudo dpkg -i libtinfo5.deb libncurses5.deb >/dev/null
rscc() { "$B/llvm-rs-cc" -I "$B/renderscript/include" -I "$B/renderscript/clang-include" -target-api 24 -O 3 -embed-bitcode-in-java -o "$1/raw" -p "$1/gen" "$2"; }
app() { # FILE: builds app.apk around FILE; Main.java comes from the standard input
  mkdir -p a/raw a/gen a/classes a/src; cat > a/src/Main.java; rscc a "$1"; find a/gen a/raw -type f
  cat > a/AndroidManifest.xml <<'END'
<manifest xmlns:android="http://schemas.android.com/apk/res/android" package="org.corpus.greeting">
  <uses-sdk android:minSdkVersion="24" android:targetSdkVersion="30"/>
  <application android:label="hello">
    <activity android:name=".Main" android:exported="true">
      <intent-filter><action android:name="android.intent.action.MAIN"/><category android:name="android.intent.category.LAUNCHER"/></intent-filter>
    </activity>
  </application>
</manifest>
END
  local p; p=$(ls -d "$S"/platforms/android-3[3-6] | head -1)/android.jar
  "$B/aapt2" link -o a/app.apk -I "$p" --manifest a/AndroidManifest.xml
  javac -nowarn -source 8 -target 8 -cp "$p" -d a/classes $(find a/gen a/src -name '*.java') 2>&1 | grep -v '^warning\|^Note\|^[0-9]* warning' || true
  "$B/d8" --min-api 24 --lib "$p" --output a $(find a/classes -name '*.class')
  ( cd a && zip -q app.apk classes.dex ); "$B/zipalign" -f 4 a/app.apk app.apk
  keytool -genkeypair -keystore k.jks -storepass android -alias a -keyalg RSA -dname CN=test -validity 30 2>/dev/null
  "$B/apksigner" sign --ks k.jks --ks-pass pass:android app.apk; ls -l app.apk | cut -d' ' -f5; }
emulator() { # starts Android and waits until it is ready
  sudo chown -R "$(id -u)" "$S"; sudo chmod 666 /dev/kvm; export ANDROID_AVD_HOME=$W/avd; mkdir -p "$W/avd"
  "$T/sdkmanager" --install emulator "$IMAGE" </dev/null 2>&1 | tr '\r' '\n' | grep -v '%\|^ *$' | tail -5 || true
  echo no | "$T/avdmanager" create avd -n t -k "$IMAGE" -d pixel_2 >/dev/null
  "$S/emulator/emulator" -version 2>/dev/null | grep -i version | head -1 || true
  "$S/emulator/emulator" -avd t -no-window -no-audio -no-boot-anim -no-snapshot -no-metrics -gpu swiftshader_indirect -memory 2048 > emulator.log 2>&1 & E=$!
  trap 'kill $E 2>/dev/null || true' EXIT; PATH=$S/platform-tools:$PATH
  timeout 420 adb wait-for-device shell 'until [ "$(getprop sys.boot_completed)" = 1 ]; do sleep 1; done' || { tail -20 emulator.log; exit 1; }
  adb shell 'echo "$(getprop ro.product.model), Android $(getprop ro.build.version.release), $(getprop ro.build.fingerprint)"'; }
start() { # installs and opens the app, then prints what it wrote to the system log
  adb install app.apk; adb logcat -c; adb shell am start -W -n org.corpus.greeting/.Main; sleep 12
  adb logcat -d -v tag -s RenderScript:V Greeting:V AndroidRuntime:E bcinfo:V bcc:V | tee log.txt; }
