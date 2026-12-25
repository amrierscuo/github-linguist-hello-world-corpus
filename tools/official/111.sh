# #111 CartoCSS: carto 1.2.0 (Apache-2.0), the original compiler, makes the map file; Mapnik 3.1.0 (LGPL-2.1) from Ubuntu draws it
. "$(dirname "$0")/lib.sh"
sudo DEBIAN_FRONTEND=noninteractive apt-get install -y -qq mapnik-utils fonts-dejavu-core tesseract-ocr >/dev/null
npm install --silent --ignore-scripts --no-audit --no-fund carto@1.2.0; export PATH="$W/node_modules/.bin:$PATH"
node --version; carto --version; dpkg-query -W mapnik-utils fonts-dejavu-core tesseract-ocr
sample hello.mss; sample project.mml; cp "$D/hello.mss" "$D/project.mml" .
# mapnik-render looks for its plugins and for the fonts in the current folder
mkdir plugins; ln -s "$(dirname "$(dpkg -L libmapnik3.1t64 | grep '/csv\.input$')")" plugins/input; ln -s /usr/share/fonts/truetype/dejavu fonts
carto project.mml > map.xml; cat map.xml
mapnik-render --xml map.xml --img hello.png --scale-factor 4; identify hello.png; cp hello.png "$OUT/111.png"
echo '---- the text that Tesseract reads in the picture'
tesseract hello.png - 2>/dev/null | tr -d '\f' | sed '/^ *$/d' | tee out.txt; same "$(cat out.txt)" 'Hello, World!'
echo '---- control 1: the label without quotes of its own, as it was before December 25, 2026'
sed "s/\"'Hello, World!'\"/\"Hello, World!\"/" hello.mss > former.mss; grep text-name former.mss; sed 's/hello\.mss/former.mss/' project.mml > former.mml
carto former.mml > former.xml; refused mapnik-render --xml former.xml --img former.png --scale-factor 4
echo '---- control 2: a misspelled property'
sed 's/text-name/text-nome/' hello.mss > wrong.mss; sed 's/hello\.mss/wrong.mss/' project.mml > wrong.mml; refused carto wrong.mml
