# #546 Portugol: the console of Portugol Studio 2.7.4 by LITE, UNIVALI (LGPL-3.0), the official program
. "$(dirname "$0")/lib.sh"
U=https://github.com/UNIVALI-LITE/Portugol-Studio/releases/download/v2.7.4/portugol-studio-2.7.4-linux-x64-standalone.zip
curl -fsSL -o p.zip "$U"; sha256sum p.zip | sed 's/^/download sha256: /'; unzip -q p.zip; rm p.zip
chmod -R u+x portugol-studio/java
run() { ( cd "$W/portugol-studio" && java/java-linux/bin/java -Xmx256m -jar aplicacao/portugol-console.jar "$1" -no-wait < /dev/null ); }
portugol-studio/java/java-linux/bin/java -version; sha256sum portugol-studio/aplicacao/portugol-console.jar
sample hello.por
run "$D/hello.por" 2>&1 | tee out.txt
grep -qx 'Hello, World!' <(tr -d '\r' < out.txt); echo 'PASS: the greeting is a line of its own'
sed 's/escreva(/escrevaa(/' "$D/hello.por" > bad.por; run "$W/bad.por" > bad.txt 2>&1 || true; cat bad.txt
if grep -q 'Hello, World!' bad.txt || ! [ -s bad.txt ]; then echo 'CONTROL ACCEPTED, it should have been refused'; exit 1; else echo 'PASS: broken copy refused'; fi
