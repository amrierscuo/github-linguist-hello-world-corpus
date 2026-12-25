# #578 QuakeC: id Software's own compiler, qcc, and its Quake engine 1.09, both built here from the published source (GPL-2.0).
# The start map, the graphics and the player model come from LibreQuake 0.09 beta (BSD-3-Clause; its pop.lmp is GPL-2.0).
. "$(dirname "$0")/lib.sh"
sudo dpkg --add-architecture i386; sudo apt-get update -qq
sudo DEBIAN_FRONTEND=noninteractive apt-get install -y -qq gcc-multilib libx11-dev:i386 libxext-dev:i386 >/dev/null
fetch() { git init -q "$1"; git -C "$1" fetch -q --depth 1 "https://github.com/id-Software/$1" "$2"; git -C "$1" checkout -q FETCH_HEAD; echo "$1 at commit $(git -C "$1" rev-parse HEAD)"; }
fetch Quake-Tools c0d1b91c74eb654365ac7755bc837e497caaca73; fetch Quake bf4ac424ce754894ac8f1dae6a3981954bc9852d; gcc --version | sed -n 1p
old='-m32 -std=gnu89 -fcommon -fno-strict-aliasing -U_FORTIFY_SOURCE -w'   # C of the 1990s for 32-bit computers
( cd Quake-Tools/qcc && gcc $old -o "$W/qcc" qcc.c pr_lex.c pr_comp.c cmdlib.c )
# the files of quake.x11 in id's Makefile.linuxi386, with C in place of the assembly files and without sound, CD and network
( cd Quake/WinQuake && printf '%s.c\n' chase cl_demo cl_input cl_main cl_parse cl_tent cmd common console crc cvar draw d_edge d_fill d_init d_modech \
    d_part d_polyse d_scan d_sky d_sprite d_surf d_vars d_zpoint host host_cmd keys menu mathlib model net_loop net_main net_none net_vcr nonintel pr_cmds \
    pr_edict pr_exec r_aclip r_alias r_bsp r_draw r_edge r_efrag r_light r_main r_misc r_part r_sky r_sprite r_surf r_vars sbar screen sv_main sv_move \
    sv_phys sv_user view wad world zone cd_null snd_null sys_linux vid_x | xargs -P 4 -n 4 gcc $old -O1 -U__i386__ -Dstricmp=strcasecmp -DX11 -c
  gcc -m32 -o "$W/quake.x11" *.o -lX11 -lXext -lm ); ls -l qcc quake.x11
curl -fsSLo lite.zip https://github.com/lavenderdotpet/LibreQuake/releases/download/v0.09-beta/lite.zip
echo '428e736b2f01d953e09a08c60bee975bdc4a0ac2219e97fa095c8af41754da83  lite.zip' | sha256sum -c
unzip -qo lite.zip -d lq; mkdir id1; find lq -iname 'pak?.pak' | while read -r p; do cp "$p" "id1/$(basename "$p" | tr A-Z a-z)"; done; ls -l id1

build() { ( cd "$1" && rm -f progs.dat && ../qcc ) || true; test -s "$1/progs.dat"; }   # qcc sets no exit code of its own when it succeeds
play() {   # starts the game with the program in this folder, waits 240 frames, saves the engine's own screenshot and quits
  { printf 'con_notifytime 60\nmap start\n'; printf 'wait\n%.0s' $(seq 240); printf 'screenshot\ntoggleconsole\nquit\n'; } > "$1/greet.cfg"
  timeout 90 ./quake.x11 -mem 64 -game "$1" +exec greet.cfg > "$1.txt" 2>&1
}
screen :98 640x480x8

for f in defs.qc hello.qc progs.src; do sample $f; done
mkdir hello; cp "$D"/{defs.qc,hello.qc,progs.src} hello/; build hello; sha256sum hello/progs.dat
must() { play "$1" || { echo "the engine stopped with $?"; tail -n 40 "$1.txt"; exit 1; }; }
must hello
grep -E 'Playing|hello/progs.dat|SERVER|entered the game|Hello|Wrote' hello.txt
same "$(grep Hello hello.txt)" 'Hello, World!'
convert hello/quake00.pcx -filter point -resize 300% "$OUT/578.png"; identify hello/quake00.pcx "$OUT/578.png"

echo '---- control 1: the sample as it was before December 25, 2026'
mkdir former; for f in hello.qc progs.src; do curl -fsSLo former/$f "https://raw.githubusercontent.com/amrierscuo/github-linguist-hello-world-corpus/7f268edbcf2fde0891a926589e8d3ae1d2bb404c/examples/%23578%20QuakeC/$f"; done
build former; refused play former; grep Error former.txt
echo '---- control 2: without the semicolon after the greeting'
mkdir broken; cp hello/{defs.qc,progs.src} broken/; sed '/Hello, World/s/;//' hello/hello.qc > broken/hello.qc; refused build broken
echo '---- control 3: the greeting sent at once, without the second of waiting'
mkdir early; cp hello/{defs.qc,progs.src} early/; sed 's/self\.think = SayHello;/SayHello();/; /nextthink/d' hello/hello.qc > early/hello.qc; build early; must early
if grep Hello early.txt; then echo 'THE GREETING ARRIVED, the comment in the sample is wrong'; exit 1; else echo 'PASS: the engine drops a message sent too early'; fi
