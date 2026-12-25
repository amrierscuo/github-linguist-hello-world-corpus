# #388 Linux Kernel Module: the kernel's own build system and module loader, on the Ubuntu kernel that runs here (GPL-2.0)
. "$(dirname "$0")/lib.sh"
for f in Kbuild hello.c hello.mod; do sample $f; done
r=$(uname -r); k=/lib/modules/$r/build
[ -e "$k/Makefile" ] || sudo apt-get install -y -qq "linux-headers-$r" >/dev/null
echo "Linux $r, $(gcc --version | head -1)"
build() { make -C "$k" M="$W/$1" modules; }
load() { sudo dmesg -C; sudo insmod "$1/hello.ko"; }
mkdir m; cp "$D/Kbuild" "$D/hello.c" m; build m; modinfo m/hello.ko | grep -v '^filename'
echo "hello.mod written by the build: $(cat m/hello.mod)" | sed "s|$W/||"
sed 's|.*/||' m/hello.mod | cmp - "$D/hello.mod" && echo "PASS: hello.mod is the one of the sample"
load m; grep '^hello ' /proc/modules | cut -d' ' -f1-5; echo "--- kernel log"; sudo dmesg --notime
same "$(sudo dmesg --notime | grep -v 'module verification failed\|taint')" 'Hello, World!'
sudo rmmod hello; grep -q '^hello ' /proc/modules && exit 1; echo "PASS: module removed"
mkdir c1; cp "$D/Kbuild" c1; sed 's/World!\\n");/World!\\n")/' "$D/hello.c" > c1/hello.c; refused build c1
mkdir c2; cp "$D/Kbuild" c2; sed 's/return 0;/return -EINVAL;/' "$D/hello.c" > c2/hello.c; build c2 >/dev/null 2>&1; refused load c2
grep -q '^hello ' /proc/modules && exit 1; echo "PASS: a module whose start fails does not stay loaded"
