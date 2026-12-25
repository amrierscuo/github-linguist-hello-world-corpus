# #393 Literate Haskell: Hugs 98 of September 2006 from Ubuntu (BSD), then GHC, the compiler of the Haskell project (BSD), from the runner
. "$(dirname "$0")/lib.sh"
sudo DEBIAN_FRONTEND=noninteractive apt-get install -y -qq hugs >/dev/null; command -v ghc >/dev/null || sudo DEBIAN_FRONTEND=noninteractive apt-get install -y -qq ghc >/dev/null
dpkg-query -W hugs; echo ':quit' | hugs +98 | grep -o 'Version: [A-Za-z]* [0-9]*'; ghc --version
sample hello.lhs; cp "$D/hello.lhs" .
echo '---- Hugs'; runhugs +98 hello.lhs | tee out.txt; same "$(cat out.txt)" 'Hello, World!'
echo '---- GHC'; ghc -v0 hello.lhs -o hello; ./hello | tee out.txt; same "$(cat out.txt)" 'Hello, World!'
echo 'the control has the sentence marked as code:'
sed '3s/^/> /' hello.lhs > bad.lhs; sed -n 3p bad.lhs; refused runhugs +98 bad.lhs; refused ghc -v0 bad.lhs -o bad
