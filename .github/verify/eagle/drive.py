"""Answers EAGLE's first-run dialogs on the virtual screen, the way a user would.

usage: drive.py <case folder> <seconds> <container name>
Reads the screen with Tesseract, clicks "Run as Freeware" (then Yes or OK if asked) and stops
as soon as EAGLE has written done.txt or its container has ended.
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


def choose(found):
    """The button to press: 'Freeware' right after 'as' on the same line, then Yes, then OK."""
    for text, x, y in found:
        if text.strip(".,&").lower() == "freeware" and any(
            t.lower() == "as" and abs(b - y) < 8 and 0 < x - a < 90 for t, a, b in found
        ):
            return "Run as Freeware", x, y
    for label in ("yes", "ok"):
        for text, x, y in found:
            if text.strip(".,&").lower() == label:
                return label, x, y
    return None


end, shot, last, repeats = time.time() + limit, 0, None, 0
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
        repeats = 0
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
