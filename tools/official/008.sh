# #008 AIDL: Google's aidl compiler from the Android SDK Build Tools that the runner already has (Android SDK license)
. "$(dirname "$0")/lib.sh"
T=$(ls -d "$ANDROID_HOME"/build-tools/[0-9]* | sort -V | tail -1); P=$(ls -d "$ANDROID_HOME"/platforms/android-[0-9][0-9] | sort -V | tail -1)
grep -h -E '^Pkg\.(Desc|Revision)' "$T/source.properties" "$P/source.properties"; sha256sum "$T/aidl" | sed "s|$ANDROID_HOME|<android-sdk>|"; javac -version
sample corpus/hello/IHello.aidl; cp -r "$D/corpus" .
"$T/aidl" --lang=java -I. -o .build corpus/hello/IHello.aidl
echo 'generated Java interface:'; grep -n -E 'GREETING|getGreeting\(\)|class (Stub|Proxy)' .build/corpus/hello/IHello.java
mkdir classes; javac -d classes -cp "$P/android.jar" .build/corpus/hello/IHello.java
echo ----; javap -constants -cp classes corpus.hello.IHello | tee api.txt; ls classes/corpus/hello; echo ----
grep -qF 'java.lang.String GREETING = "Hello, World!";' api.txt; grep -qF 'java.lang.String getGreeting() throws android.os.RemoteException;' api.txt
test -f 'classes/corpus/hello/IHello$Stub.class'; test -f 'classes/corpus/hello/IHello$Stub$Proxy.class'
echo 'PASS: the compiled Binder interface holds the greeting, getGreeting(), Stub and Proxy'
echo 'the control has no semicolon after the constant:'
mkdir -p bad/corpus/hello; sed 's/World!";/World!"/' "$D/corpus/hello/IHello.aidl" > bad/corpus/hello/IHello.aidl; refused "$T/aidl" --lang=java -Ibad -o badout bad/corpus/hello/IHello.aidl
