"""agsroom.py ROOM.crm: links the room event "enters screen after fade-in" to room_AfterFadeIn, as the Events panel of the AGS editor does.

The editor keeps this link in the room file, not in the script. The names of all other room and hotspot handlers are emptied.
Layout: Common/game/room_file.cpp of AGS 3.6.3, room format 3.6.3 (0x8dd2)."""
import struct
import sys

path = sys.argv[1]
data = open(path, "rb").read()
pos = 0


def take(fmt):
    global pos
    values = struct.unpack_from("<" + fmt, data, pos)
    pos += struct.calcsize("<" + fmt)
    return values


version, block, size = take("hbq")
version &= 0xFFFF
assert (version, block) == (0x8DD2, 1), f"other room format: {version:#x}, block {block}"
start, end = pos, pos + size
take("i")                                    # colour depth
take(f"{take('h')[0]}h")                     # walk-behind baselines
hotspots = take("i")[0]
take(f"{2 * hotspots}h")                     # points to walk to
for _ in range(2 * hotspots):                # names, then script names
    take(f"{take('i')[0]}s")
assert take("i") == (0,), "polygon areas are not expected"
take("4h")                                   # edges
assert take("h") == (0,), "objects are not expected"
assert take("i") == (0,), "old variables are not expected"
regions = take("i")[0]
events = pos


def names():
    global pos
    found = []
    for _ in range(take("i")[0]):
        stop = data.index(0, pos)
        found.append(data[pos:stop].decode())
        pos = stop + 1
    return found


room = names()
others = [names() for _ in range(hotspots + regions)]
print(f"room format {version:#x}, {hotspots} hotspots, {regions} regions")
print("handlers before:", [name for part in [room, *others] for name in part if name])
assert len(room) == 10, room
room = [""] * 7 + ["room_AfterFadeIn"] + [""] * 2
new = b"".join(struct.pack("<i", len(part)) + b"".join(name.encode() + b"\0" for name in part)
               for part in [room, *([""] * len(part) for part in others)])
body = data[start:events] + new + data[pos:end]
with open(path, "wb") as out:
    out.write(data[:3] + struct.pack("<q", len(body)) + body + data[end:])
print("handlers now:", [name for name in room if name])
