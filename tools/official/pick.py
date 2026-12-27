"""pick.py: turns the inputs of the workflow "Capture screenshots and run official tools" into its lists of machines, one for each script.

It reads SCREENSHOTS, LINUX and OTHERS from the environment, as typed by the person who starts the workflow, and prints one line for each
list. A line "# runner: NAME" in a NNN.mac.sh script chooses its Mac."""
import json
import os
import pathlib
import re

here = pathlib.Path(__file__).resolve().parent


def asked(name):
    return list(dict.fromkeys(re.findall(r"\d{3}", os.environ.get(name, ""))))


pictures = json.loads((here.parent / "screenshots/list.json").read_text(encoding="utf-8"))
macs = []
if "macos" in os.environ.get("OTHERS", ""):
    for script in sorted(here.glob("???.mac.sh")):
        if not asked("OTHERS") or script.name[:3] in asked("OTHERS"):
            runner = re.search(r"^# runner: (\S+)$", script.read_text(encoding="utf-8"), re.M)
            macs.append({"id": script.name[:3], "runner": runner[1] if runner else "macos-15"})
print("items=" + json.dumps([item for item in pictures if item["id"] in asked("SCREENSHOTS")], ensure_ascii=False))
print("linux=" + json.dumps([number for number in asked("LINUX") if (here / f"{number}.sh").is_file()]))
print("macos=" + json.dumps(macs))
