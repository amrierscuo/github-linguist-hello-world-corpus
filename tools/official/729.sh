# #729 Type Language: tl-parser, the TL compiler that Telegram publishes with TDLib (GPL-2.0-or-later)
. "$(dirname "$0")/lib.sh"
git clone -q --depth 1 --filter=blob:none --sparse https://github.com/tdlib/td td; git -C td sparse-checkout set td/generate/tl-parser
git -C td log -1 --format='tdlib/td %H %cI'
cmake -S td/td/generate/tl-parser -B b >/dev/null; cmake --build b >/dev/null; P=b/tl-parser
sample hello.tl
cat "$D/hello.tl"
"$P" -v -E -e out.tlo "$D/hello.tl"; xxd out.tlo
python3 -I - <<'E'
import zlib
d = open('out.tlo', 'rb').read(); n = zlib.crc32(b'corpus.greeting text:string = corpus.Greeting')
assert b'corpus.greeting' in d and b'corpus.Greeting' in d and n.to_bytes(4, 'little') in d
print('PASS: the compiled schema holds corpus.greeting with constructor number 0x%08x' % n)
E
echo 'the copy without an equals sign:'
sed 's/:string = /:string /' "$D/hello.tl" > bad.tl; refused "$P" -e bad.tlo bad.tl
echo 'the copy without the line that declares the string type:'
sed 1d "$D/hello.tl" > undeclared.tl; refused "$P" -e undeclared.tlo undeclared.tl
