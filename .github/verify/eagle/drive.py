"""Answers EAGLE's first-run dialogs on the virtual screen, the way a user would.

usage: drive.py <case folder> <seconds> <container name>
Reads the screen with Tesseract, clicks "EAGLE Express", the free version (then Yes or OK if
asked) and stops as soon as EAGLE has written done.txt, its container has ended or nothing changes.
Exit code 3 means that EAGLE showed no window at all, so the caller can start it again.
"""
import csv, io, pathlib, subprocess, sys, time

case, limit, name = pathlib.Path(sys.argv[1]), int(sys.argv[2]), sys.argv[3]
SCALE = 3


def run(*cmd):
    return subprocess.run(cmd, capture_output=True, text=True)


def words(png):
    big = str(png) + ".big.png"
    run("convert", str(png), "-resize", f"{SCALE * 100}%", "-colorspace", "Gray", big)
    tsv = run("tesseract", big, "-", "--psm", "11", "tsv").stdout
    pathlib.Path(big).unlink(missing_ok=True)
    found = []
    for row in csv.DictReader(io.StringIO(tsv), delimiter="\t", quoting=csv.QUOTE_NONE):
        text = (row.get("text") or "").strip()
        if text:
            x = (int(row["left"]) + int(row["width"]) / 2) / SCALE
            y = (int(row["top"]) + int(row["height"]) / 2) / SCALE
            found.append((text, int(x), int(y)))
    return found


def clean(text):
    return text.strip("|[](){}.,&").lower()


def choose(found):
    """The button to press: "EAGLE Express" (the free version), then Yes, then OK."""
    for text, x, y in found:
        # The button shares its line with Cancel; the explanation above it does not.
        if clean(text) == "express" and any(clean(t) == "cancel" and abs(b - y) < 8 for t, a, b in found):
            return "EAGLE Express", x, y
    for label in ("yes", "ok"):
        for text, x, y in found:
            if clean(text) == label:
                return label, x, y
    return None


STALL = 45  # seconds without any change on the screen
BLANK = 20  # seconds to wait for the first window; it normally takes one or two
seen, code = False, 0
end, shot, last, repeats, changed = time.time() + limit, 0, None, 0, time.time()
while time.time() < end:
    if (case / "done.txt").exists():
        print("EAGLE finished its script")
        break
    if not run("docker", "ps", "-q", "-f", f"name=^{name}$").stdout.strip():
        print("the EAGLE container has ended")
        break
    png = case / f"screen{shot:02d}.png"
    run("import", "-window", "root", str(png))
    found = words(png)
    line = " ".join(t for t, _, _ in found)
    if line == last:
        png.unlink(missing_ok=True)
    else:
        print(f"screen{shot:02d}: {line[:600]}", flush=True)
        shot, last = shot + 1, line
        repeats, changed = 0, time.time()
    seen = seen or bool(found)
    if not seen and time.time() - changed > BLANK:
        print("EAGLE has shown no window")
        print(run("xwininfo", "-root", "-tree").stdout[:3000])
        code = 3
        break
    if time.time() - changed > STALL:
        print("nothing has changed on the screen, giving up")
        break
    pick = choose(found)
    if pick and repeats < 6:
        label, x, y = pick
        print(f"  press {label} at {x},{y}", flush=True)
        run("xdotool", "mousemove", str(x), str(y), "click", "1")
        repeats += 1
        if repeats in (3, 5):
            run("xdotool", "key", "Return")
    time.sleep(1)
else:
    print("time limit reached")
run("import", "-window", "root", str(case / "screen_final.png"))
sys.exit(code)
