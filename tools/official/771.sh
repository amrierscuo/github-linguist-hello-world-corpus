# #771 Wikitext: MediaWiki (GPL-2.0-or-later), the wiki the format belongs to, from its official container image
. "$(dirname "$0")/lib.sh"
I=mediawiki:1.47; docker pull -q "$I"; docker image inspect --format '{{index .RepoDigests 0}}' "$I"
sample hello.mediawiki
docker run --rm -v "$D/hello.mediawiki:/in.wiki:ro" "$I" bash -c '
  set -e; cd /var/www/html
  php maintenance/run.php install --dbtype=sqlite --dbpath=/tmp/db --server=http://localhost --scriptpath=/w --pass="$(head -c 18 /dev/urandom | base64)" Corpus Admin >/dev/null
  php maintenance/run.php Version; echo ----
  php maintenance/run.php parse < /in.wiki; echo; echo ----; sed "s/=//g" /in.wiki | php maintenance/run.php parse' | tee out.html
awk '/^----$/{n++; next} n==1' out.html > page.html; awk '/^----$/{n++; next} n==2' out.html > control.html
grep -qE '<h1[^>]*>Greeting</h1>' page.html; grep -q '<p>Hello, World!' page.html; echo 'PASS: heading Greeting and paragraph Hello, World!'
echo 'every text is valid Wikitext, so the control is the copy without the equals signs:'
if grep -q '<h1' control.html; then echo 'UNEXPECTED HEADING'; exit 1; else echo 'PASS: no heading in the control'; fi
