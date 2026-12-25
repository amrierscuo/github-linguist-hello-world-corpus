# minutes: 28
# #826 nesC: nesC 1.4.0, TinyOS and its tools (BSD licenses), Ubuntu's avr-gcc, the AVR mote simulator Avrora and TinyOS's own PrintfClient
. "$(dirname "$0")/lib.sh"
for f in Makefile HelloAppC.nc HelloC.nc; do sample $f; done
sudo apt-get install -y -qq bison flex gperf automake autoconf gcc-avr avr-libc binutils-avr simavr default-jdk-headless python-is-python3 >/dev/null
get() { mkdir "$2"; curl -fsSL --retry 3 --max-time 180 "https://codeload.github.com/$1" | tar xz -C "$2" --strip-components 1; }
get tinyos/nesc/tar.gz/ce8484f3dd44357db465f35924c5f5c282180618 nesc; get tinyos/tinyos-main/tar.gz/a59dd13dde8192ee06c004bc90167213acec56ea tinyos
export PATH="$W/usr/bin:$PATH" TINYOS_ROOT_DIR="$W/tinyos"
step() { if ! "$@" > step.log 2>&1; then echo "FAILED: $*"; tail -40 step.log; exit 1; fi; }
cd nesc; step sh Bootstrap; step ./configure --prefix="$W/usr"; step make -j4; step make install; cd ..
{ nescc --version 2>&1 | head -2; } || true; avr-gcc --version | head -1
cd tinyos/tools; step bash Bootstrap; step ./configure --prefix="$W/usr"; step make -C tinyos/misc install; cd ../..
build() { ( cd "$1" && rm -rf build && make micaz ) 2>&1 | sed 's/\x1b\[[0-9;]*m//g' > "$1.log" || true; tail -"${2:-12}" "$1.log" | cut -c1-400; [ -f "$1/build/micaz/main.exe" ]; }
mkdir old new; cp "$D"/HelloC.nc "$D"/HelloAppC.nc "$D"/Makefile old; cp "$D"/HelloC.nc "$D"/HelloAppC.nc new
printf '%s\n' 'COMPONENT=HelloAppC' 'CFLAGS += -I$(TINYOS_OS_DIR)/lib/printf' 'include $(TINYOS_ROOT_DIR)/Makefile.include' > new/Makefile
echo '=== the sample as it is, with MAKERULES as in TinyOS 2.1'; ( export MAKERULES=$W/tinyos/support/make/Makerules; build old ) || echo "no program"
echo '=== the same with the Makefile of the TinyOS printf tutorial'; build new 40
cp new/build/micaz/main.exe hello.elf; avr-objdump -zhD hello.elf > hello.od
echo '=== simavr'; timeout 12 simavr -m atmega128 -f 7372800 hello.elf 2>&1 | head -c 1500 || true; echo
echo '=== Avrora and PrintfClient'
curl -fsSL --retry 3 --max-time 120 -o avrora.jar https://sourceforge.net/projects/avrora/files/avrora-beta-1.7.117.jar/download; sha256sum avrora.jar
j=tinyos/tools/tinyos/java; mkdir -p gen/net/tinyos/tools classes; i=tinyos/tos
nescc-mig java -I$i/types -I$i/platforms/null -I$i/lib/serial -I$i/system -DNEW_PRINTF_SEMANTICS -java-classname=net.tinyos.tools.PrintfMsg $i/lib/printf/printf.h printf_msg -o gen/net/tinyos/tools/PrintfMsg.java
javac -nowarn -encoding ISO-8859-1 -d classes -sourcepath gen:$j $j/net/tinyos/tools/PrintfClient.java 2>&1 | tail -15
mote() { # PROGRAM NAME: runs the mote for a while with its serial port on the network, and TinyOS's client on that port
  timeout 60 java -jar avrora.jar -platform=micaz -simulation=sensor-network -nodecount=1 -seconds=20 -monitors=serial,leds,real-time -ports=0:0:2390 "$1" > "$2.sim" 2>&1 & local a=$!
  sleep 4; timeout 25 java -cp classes net.tinyos.tools.PrintfClient -comm network@localhost:2390 > "$2.txt" 2> "$2.err" || true
  wait $a || true; echo "--- simulator"; sed 's/\x1b\[[0-9;]*m//g' "$2.sim" | head -c 2500; echo "--- client"; cat "$2.txt"; head -c 600 "$2.err"; }
mote hello.elf elf; [ -s elf.txt ] || mote hello.od od
grep -h 'Hello, World!' elf.txt od.txt 2>/dev/null && echo "PASS: TinyOS's client reads the greeting from the mote"
mkdir c1; cp new/Makefile new/HelloAppC.nc c1; sed 's/printfflush();/printfflush()/' "$D/HelloC.nc" > c1/HelloC.nc; refused build c1 6
