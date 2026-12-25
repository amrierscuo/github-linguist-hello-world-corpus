# #077 Brainfuck: bfi, the portable interpreter that Urban Mueller, the author of the language, put on Aminet with his compiler
. "$(dirname "$0")/lib.sh"
curl -fsSL -o b.lha https://aminet.net/dev/lang/brainfuck-2.lha; sha256sum b.lha | sed 's/^/download sha256: /'
lhasa xq b.lha; find . -type f | sort; C=$(find . -iname bfi.c | head -1); gcc --version | sed -n 1p; cat "$C" | sha256sum | sed 's/-$/bfi.c/'
# bfi.c calls chkabort(), a function of the Amiga C library that only looks for Ctrl-C; Linux has none, so an empty one is added
echo 'void chkabort(void) { }' > chkabort.c
gcc -std=gnu99 -w -o bfi "$C" chkabort.c
sample hello.bf
./bfi "$D/hello.bf" | tee out.txt
same "$(cat out.txt)" 'Hello, World!'
echo 'the control is a copy without the first plus sign:'
sed '1s/^+//' "$D/hello.bf" > other.bf; ./bfi other.bf | tee c.txt; same "$(head -c 5 c.txt)" 'Gdkkn'
