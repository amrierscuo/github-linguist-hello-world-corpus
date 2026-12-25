# minutes: 25
# #360 Kickstart: Anaconda, the installer of Fedora 45 (GPL-2.0-or-later), in a virtual machine without any disk
. "$(dirname "$0")/lib.sh"
sample hello.ks
sudo apt-get install -y -qq qemu-system-x86 cpio socat tesseract-ocr >/dev/null; sudo chmod 666 /dev/kvm
curl -fsSL --retry 3 --max-time 600 -o f.iso https://download.fedoraproject.org/pub/fedora/linux/releases/45/Everything/x86_64/iso/Fedora-Everything-netinst-x86_64-45-1.4.iso
echo "42abc36792f91575b2f541db19110cc661864819031e57cd5f5c9ec764ebbddf  f.iso" | sha256sum -c -
mkdir iso; sudo mount -o loop,ro f.iso iso; cp iso/images/pxeboot/vmlinuz iso/images/pxeboot/initrd.img .; chmod u+w initrd.img; sudo umount iso
label=$(sudo blkid -o value -s LABEL f.iso); echo "disc: $label"
boot() { # NAME TEXT: starts the installer with NAME.ks (put into the first RAM disk, as virt-install does) until the screen shows TEXT
  echo "=== $1.ks"; mkdir "$1"; cp "$1.ks" "$1/hello.ks"; cp initrd.img "$1.img"; ( cd "$1" && echo hello.ks | cpio -o -H newc --quiet | gzip ) >> "$1.img"
  qemu-system-x86_64 -enable-kvm -cpu host -smp 2 -m 4096 -display none -vga std -no-reboot -nic user -cdrom f.iso -kernel vmlinuz -initrd "$1.img" \
    -append "inst.stage2=hd:LABEL=$label inst.ks=file:/hello.ks console=ttyS0 console=tty0" -serial "file:$1.serial" -monitor "unix:$1.mon,server,nowait" &
  local q=$! found=; for _ in $(seq 60); do sleep 6; echo "screendump $W/$1.ppm" | socat - "unix-connect:$1.mon" >/dev/null 2>&1 || break; sleep 1
    [ -s "$1.ppm" ] || continue; convert "$1.ppm" "$OUT/360-$1.png"; convert "$1.ppm" -colorspace gray -negate -resize 200% t.png; tesseract t.png - 2>/dev/null > "$1.txt" || true
    grep -qiF "$2" "$1.txt" && { found=1; break; }; done
  kill $q 2>/dev/null || true; wait $q 2>/dev/null || true; echo "--- text on the screen"; grep -v '^ *$' "$1.txt" || true; echo "--- end of the serial console"; tail -c 1500 "$1.serial" | tr -d '\r'; echo; [ -n "$found" ]; }
cat > new.ks <<'END'
lang en_US.UTF-8
keyboard us
timezone UTC
text

%pre
exec > /dev/tty6
chvt 6
echo 'Hello, World!'
%end
END
sed '$d' new.ks > bad.ks
boot new 'Hello, World!' && echo "PASS: the installer shows the greeting" || echo "the greeting did not come"
boot bad 'does not end with' && echo "PASS: broken copy refused" || echo "no message for the broken copy"
