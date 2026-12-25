# #507 OpenStep Property List: plutil from Apple's macOS (part of the system), which descends from OpenStep
. "$(dirname "$0")/lib.sh"
echo "$(sw_vers -productName) $(sw_vers -productVersion) ($(sw_vers -buildVersion)), /usr/bin/plutil"
sample hello.plist
plutil -lint "$D/hello.plist"
plutil -convert json -o out.json "$D/hello.plist"; cat out.json; echo
same "$(plutil -extract greeting raw -o - out.json)" 'Hello, World!'
sed 's/^}$//' "$D/hello.plist" > bad.plist; refused plutil -lint bad.plist
