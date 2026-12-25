# #452 Mustache: the original Mustache, a Ruby gem (MIT)
. "$(dirname "$0")/lib.sh"
export GEM_HOME="$W/gems"; gem install --silent --no-document mustache -v 1.1.2
R='require "mustache"; puts "Mustache #{Gem.loaded_specs["mustache"].version}, Ruby #{RUBY_VERSION}"; print Mustache.render(File.read(ARGV[0]), name: "World")'
sample hello.mustache
ruby -e "$R" "$D/hello.mustache" | tee out.txt
same "$(sed 1d out.txt)" 'Hello, World!'
sed 's/}}/}/' "$D/hello.mustache" > bad.mustache; refused ruby -e "$R" bad.mustache
