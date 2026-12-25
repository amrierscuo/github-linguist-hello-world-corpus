# #391 Literate Agda: Agda 2.6.3, its standard library 1.7.3 and GHC 9.4.7, all from Ubuntu (free licenses)
. "$(dirname "$0")/lib.sh"
sudo DEBIAN_FRONTEND=noninteractive apt-get install -y -qq --no-install-recommends agda-bin agda-stdlib libghc-agda-dev ghc >/dev/null
export PATH="/usr/bin:$PATH"; dpkg-query -W agda-bin agda-stdlib ghc; agda --version; ghc --version
sudo chown -R "$(id -u)" /usr/share/agda-stdlib # Agda writes its interface files next to the library
sample Hello.lagda; cp "$D/Hello.lagda" .
agda --guardedness -i /usr/share/agda-stdlib -i . --compile Hello.lagda > build.txt 2>&1 || { tail -n 30 build.txt; exit 1; }
grep -E '^ *Checking Hello ' build.txt | sed "s|$W|<work>|"
echo ----; ./Hello | tee out.txt; echo ----
same "$(cat out.txt)" 'Hello, World!'
echo 'the control has the sentence inside the code block:'
s=$(sed -n 3p Hello.lagda); echo "$s"; mkdir bad; awk -v s="$s" '$0 != s { print } /^\\begin\{code\}/ { print s }' Hello.lagda > bad/Hello.lagda
cd bad; refused agda --guardedness -i /usr/share/agda-stdlib -i . Hello.lagda
