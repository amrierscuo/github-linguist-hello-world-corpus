# #784 XCompose: libX11 of X.Org (MIT), the library the Compose file format belongs to, with a virtual X server and a small program that presses the keys
. "$(dirname "$0")/lib.sh"
dpkg-query -W libx11-6; gcc -o compose "$(dirname "$0")/compose.c" -lX11
screen :95; xmodmap -e 'keycode 108 = Multi_key'
if locale -a | grep -ix "en_US.utf8" >/dev/null; then export LC_ALL=en_US.UTF-8; else export LC_ALL=C.UTF-8; fi; unset XMODIFIERS || true
sample XCompose
XCOMPOSEFILE="$D/XCompose" ./compose Multi_key h w | tee out.txt
same "$(tail -1 out.txt)" 'composed: Hello, World!'
sed 's/<w> :/<w>/' "$D/XCompose" > bad; echo 'broken copy, without the colon:'; XCOMPOSEFILE="$W/bad" refused ./compose Multi_key h w
