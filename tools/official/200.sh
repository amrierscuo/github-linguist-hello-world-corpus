# #200 FIGlet Font: FIGlet 2.2.5 (BSD-3-Clause), the program the format belongs to
. "$(dirname "$0")/lib.sh"
dpkg-query -W figlet; figlet -v | sed -n 1,3p
sample greeting.flf
figlet -w 200 -d "$D" -f greeting 'Hello, World!' | tee out.txt
same "$(sed 's/ *$//' out.txt)" 'Hello, World!'
sed '1s/^flf2a/xxxxx/' "$D/greeting.flf" > bad.flf; refused figlet -d "$W" -f bad 'Hello, World!'
