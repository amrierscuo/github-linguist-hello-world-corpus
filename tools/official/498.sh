# #498 Opal: the opal gem 1.8.3 (MIT), the compiler from Ruby to JavaScript; its own command runs the result in Node.js
. "$(dirname "$0")/lib.sh"
export GEM_HOME="$W/gems" PATH="$W/gems/bin:$PATH"; gem install --silent --no-document opal -v 1.8.3
opal --version; ruby --version; node --version
sample hello.opal; cp "$D/hello.opal" .
opal hello.opal | tee out.txt; same "$(cat out.txt)" 'Hello, World!'
echo '---- control 1: the sample as it was before December 25, 2026, with alert, which Opal alone does not have'
curl -fsSLo former.opal https://raw.githubusercontent.com/amrierscuo/github-linguist-hello-world-corpus/7f268edbcf2fde0891a926589e8d3ae1d2bb404c/examples/%23498%20Opal/hello.opal
refused opal former.opal
echo '---- control 2: without the closing quote'
sed 's/!"/!/' hello.opal > broken.opal; refused opal broken.opal
