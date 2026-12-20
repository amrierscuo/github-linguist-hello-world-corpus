"""Convert the Intel HEX ROM files of Parallax's Propeller 1 Design to $readmemh format."""
import sys

src, dst = sys.argv[1:]
data = bytearray()
for line in open(src, encoding="ascii"):
    line = line.strip()
    if not line:
        continue
    assert line[0] == ":", line
    raw = bytes.fromhex(line[1:])
    assert sum(raw) & 0xFF == 0, "bad checksum: " + line
    if raw[3] == 0:
        data += raw[4:4 + raw[0]]
assert len(data) == 4096 * 4, len(data)
with open(dst, "w", encoding="ascii", newline="\n") as out:
    for i in range(0, len(data), 4):
        out.write(data[i:i + 4].hex() + "\n")
