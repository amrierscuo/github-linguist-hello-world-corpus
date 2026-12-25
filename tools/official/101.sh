# #101 CWeb: CTANGLE and CWEAVE of CWEB, by Donald E. Knuth and Silvio Levy, as TeX Live ships them
. "$(dirname "$0")/lib.sh"
sudo DEBIAN_FRONTEND=noninteractive apt-get install -y -qq --no-install-recommends texlive-binaries texlive-base texlive-extra-utils >/dev/null
dpkg-query -W texlive-binaries; ctangle --version | sed -n 1p; gcc --version | sed -n 1p
sample hello.w; cp "$D/hello.w" .
ctangle hello.w; gcc -std=c11 -Wall -Wextra hello.c -o hello
echo ----; ./hello | tee out.txt; echo ----
same "$(cat out.txt)" 'Hello, World!'
echo 'typesetting the same file:'; cweave hello.w; pdftex -interaction=nonstopmode -halt-on-error hello.tex | tail -2
pdftotext hello.pdf - 2>/dev/null | grep -F 'Hello,' || true
echo 'the control has no closing quote:'
sed 's/World!")/World!)/' "$D/hello.w" > bad.w; refused ctangle bad.w
