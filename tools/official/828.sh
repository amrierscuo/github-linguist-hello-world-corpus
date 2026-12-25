# #828 pkg-config: the original pkg-config 0.29.2 of freedesktop.org (GPL-2.0-or-later), built from its release
. "$(dirname "$0")/lib.sh"
curl -fsSL -o p.tgz https://pkgconfig.freedesktop.org/releases/pkg-config-0.29.2.tar.gz; sha256sum p.tgz | sed 's/^/download sha256: /'; tar -xzf p.tgz
( cd pkg-config-0.29.2 && ./configure --with-internal-glib CFLAGS='-O1 -w -std=gnu11' >../build.txt 2>&1 && make -j4 >>../build.txt 2>&1 ) || { tail -20 build.txt; exit 1; }
P="$W/pkg-config-0.29.2/pkg-config"; echo "pkg-config $("$P" --version)"
sample hello.pc
export PKG_CONFIG_LIBDIR="$D"
"$P" --validate hello; "$P" --modversion hello; "$P" --variable=greeting hello | tee out.txt
same "$(cat out.txt)" 'Hello, World!'
sed '/^Version:/d' "$D/hello.pc" > hello.pc; PKG_CONFIG_LIBDIR="$W" refused "$P" --validate hello
