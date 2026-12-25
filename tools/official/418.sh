# #418 Markdown: John Gruber's Markdown.pl 1.0.1 (BSD) and cmark, the CommonMark reference implementation in C (BSD-2-Clause)
. "$(dirname "$0")/lib.sh"
dpkg-query -W markdown cmark; markdown --version | sed -n 1,3p; cmark --version | sed -n 1p
sample hello.md
markdown "$D/hello.md" | tee a.html; same "$(cat a.html)" '<h1>Hello, World!</h1>'
cmark "$D/hello.md" | tee b.html; same "$(cat b.html)" '<h1>Hello, World!</h1>'
echo 'every text is valid Markdown, so the control is a copy without the heading mark:'
sed 's/^# //' "$D/hello.md" | cmark | tee c.html; same "$(cat c.html)" '<p>Hello, World!</p>'
