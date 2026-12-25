# #786 XML Property List: plutil from Apple's macOS (part of the system); Apple is the author of the format
. "$(dirname "$0")/lib.sh"
echo "$(sw_vers -productName) $(sw_vers -productVersion) ($(sw_vers -buildVersion)), /usr/bin/plutil"
sample hello.plist
plutil -lint "$D/hello.plist"
plutil -extract greeting raw -o - "$D/hello.plist" | tee out.txt
same "$(cat out.txt)" 'Hello, World!'
sed 's/<\/dict>//' "$D/hello.plist" > bad.plist; refused plutil -lint bad.plist
