# #720 Textile: PHP-Textile (BSD-3-Clause), the original Textile processor
. "$(dirname "$0")/lib.sh"
composer require -n -q netcarver/textile; composer show netcarver/textile 2>/dev/null | grep -E '^(name|versions)'; php -r 'echo "PHP ", PHP_VERSION, "\n";'
T='require "vendor/autoload.php"; echo (new \Netcarver\Textile\Parser())->parse(file_get_contents($argv[1])), "\n";'
sample hello.textile
php -r "$T" "$D/hello.textile" | tee out.html
same "$(cat out.html)" '<p>Hello, <strong>World</strong>!</p>'
echo 'every text is valid Textile, so the control is a copy without the asterisks:'
tr -d '*' < "$D/hello.textile" > plain.textile; php -r "$T" plain.textile | tee c.html; same "$(cat c.html)" '<p>Hello, World!</p>'
