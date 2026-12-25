# #738 Untyped Plutus Core: the uplc program of IntersectMBO/plutus, the implementation of the Plutus language (Apache-2.0)
. "$(dirname "$0")/lib.sh"
U=https://github.com/IntersectMBO/plutus/releases/download/1.73.0.0/uplc-x86_64-linux-ghc96
curl -fsSL -o uplc "$U"; chmod +x uplc; echo "uplc 1.73.0.0, sha256 $(sha256sum < uplc | cut -d' ' -f1)"
sample hello.uplc
./uplc evaluate --input "$D/hello.uplc" | tee out.txt || { ./uplc evaluate --help; exit 1; }
same "$(tr -s ' \n' ' ' < out.txt | sed 's/ $//')" '(con string "Hello, World!")'
sed 's/)$//' "$D/hello.uplc" > bad.uplc; refused ./uplc evaluate --input bad.uplc
