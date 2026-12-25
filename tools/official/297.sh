# #297 Hosts File: the resolver of the GNU C Library (LGPL-2.1-or-later) reads the sample in place of /etc/hosts, in a private mount only
. "$(dirname "$0")/lib.sh"
getent --version | sed -n 1p
sample hosts
ask() { sudo unshare -m sh -c 'mount --bind "$1" /etc/hosts && exec getent -s files hosts "$2"' _ "$1" hello-world.example.invalid; }
ask "$D/hosts" | tee out.txt
same "$(awk '{print $1, $2}' out.txt)" '192.0.2.1 hello-world.example.invalid'
sed 's/192.0.2.1/192.0.2.999/' "$D/hosts" > bad; refused ask "$W/bad"
