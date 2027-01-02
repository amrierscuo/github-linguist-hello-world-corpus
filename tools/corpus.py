"""Audit the frozen corpus baseline and refresh counts, the README status and checksums (stdlib only)."""
from __future__ import annotations

import argparse
import csv
import hashlib
import json
import re
from pathlib import Path, PurePosixPath
from urllib.parse import quote

ROOT = Path(__file__).resolve().parents[1]
COUNT = 836
REFERENCE_HASH = "183243e30496ba53f5f8743b0e39c9f0e0bccc5a32639f7b541cc2285db0e043"
README = ROOT / "README.md"
RANK_START = "<!-- ranks:start -->"
RANK_END = "<!-- ranks:end -->"
RANKS = ROOT / "docs/RANKS.md"
DEX = ROOT / "site/index.html"
GRADES = {
    "S": "Everything in A, and a picture of the result, a public run that can be repeated, and a broken copy that was refused",
    "A": "The original, reference or an established program ran or read the sample, and the result was seen",
    "B": "The original program, but a partial check: outside its real environment, or only compiled or parsed",
    "C": "A compatible replacement, a fork or a continuation of the original program, and the result was seen",
    "D": "An independent program by someone else, and the result was seen",
    "E": "An independent program by someone else only compiled or read the sample",
    "F": "No valid check",
}
RANK_NEEDS = {"picture", "public run", "refused broken copy"}
# The tracker states the toolchain in one of two forms; the rank page shows the part still to run.
NEEDED = (
    re.compile(r"^Syntax: .+? \(official\)\. Behavior: (?P<needed>.+?) \(official, not yet run\)(?:; .+)?$"),
    re.compile(r"^(?P<needed>.+?) \(official toolchain, not yet run\)(?:; .+)?$"),
)


def digest(path: Path) -> str:
    return hashlib.sha256(path.read_bytes()).hexdigest()


def require(condition: bool, message: str) -> None:
    if not condition:
        raise ValueError(message)


def inside(relative: str) -> Path:
    require(isinstance(relative, str) and bool(relative), "Empty or invalid path")
    posix = PurePosixPath(relative)
    require(not posix.is_absolute() and ".." not in posix.parts,
            f"Unsafe path: {relative}")
    require("\\" not in relative and ":" not in relative,
            f"Paths must be portable and relative: {relative}")
    path = (ROOT / relative).resolve()
    require(path.is_relative_to(ROOT), f"Path outside corpus: {relative}")
    return path


def load_and_audit() -> dict:
    require(digest(ROOT / "reference/languages.yml") == REFERENCE_HASH,
            "The canonical languages.yml has changed")
    # The seed manifest includes the ORIGINAL tracker/README. Only its frozen
    # reference files should still match after the corpus has been populated.
    for line in (ROOT / "reference/SHA256SUMS.txt").read_text().splitlines():
        expected, relative = line.split("  ", 1)
        if relative.startswith("reference/"):
            require(digest(inside(relative)) == expected,
                    f"Frozen seed reference changed: {relative}")

    tracker = json.loads((ROOT / "tracking/languages_tracker.json").read_text(encoding="utf-8"))
    entries = tracker["entries"]
    require(tracker["language_count"] == COUNT and len(entries) == COUNT,
            "Expected exactly 836 canonical entries")
    with (ROOT / "reference/languages.csv").open(encoding="utf-8", newline="") as stream:
        rows = list(csv.DictReader(stream))
    numbered = [line.split("\t", 1) for line in
                (ROOT / "reference/languages.txt").read_text(encoding="utf-8").splitlines()]
    require(len(rows) == COUNT and len(numbered) == COUNT, "Reference list count mismatch")
    require(len({entry["name"] for entry in entries}) == COUNT, "Duplicate canonical name")
    require(len({entry["linguist"]["language_id"] for entry in entries}) == COUNT,
            "Duplicate canonical language_id")
    require(len({entry["folder"] for entry in entries}) == COUNT, "Duplicate example folder")

    for ordinal, (entry, row, line) in enumerate(zip(entries, rows, numbered), 1):
        label = f"{ordinal:04d} {entry['name']}"
        require(entry["ordinal"] == ordinal == int(row["ordinal"]) == int(line[0]),
                f"Canonical ordinal mismatch: {label}")
        require(entry["name"] == row["name"] == line[1], f"Canonical name mismatch: {label}")
        metadata = entry["linguist"]
        require(metadata["language_id"] == int(row["language_id"]), f"ID mismatch: {label}")
        require(metadata["type"] == row["type"], f"Type mismatch: {label}")
        extensions = metadata["extensions"]
        require((extensions[0] if extensions else "") == row["primary_extension"],
                f"Primary extension mismatch: {label}")
        folder = inside(entry["folder"])
        require(entry["folder"] == f"examples/#{ordinal:03d} " + entry["name"].replace("*", "∗"),
                f"Folder does not preserve canonical order: {label}")
        tracking = entry["tracking"]
        documentary = tracking["verification_status"] == "documentary_closed"
        for field in ("artifact_created", "syntax_verified", "semantic_verified"):
            require(isinstance(tracking[field], bool), f"Invalid flag {field}: {label}")
        require(not tracking["semantic_verified"] or tracking["syntax_verified"],
                f"Semantic verification requires syntax verification: {label}")
        require(not tracking["syntax_verified"] or tracking["artifact_created"],
                f"Verification without an artifact: {label}")
        if documentary:
            require(ordinal == 750 and entry["name"] == "Verse" and
                    tracking["syntax_verified"] and not tracking["semantic_verified"] and not tracking["blockers"],
                    f"Invalid documentary closure: {label}")
        require(tracking["semantic_verified"] != bool(tracking.get("obstacle")),
                f"An obstacle is required until the original program has run the sample, and only then: {label}")
        rank = tracking.get("rank") or {}
        grade = rank.get("grade", "")
        require(grade.rstrip("+-") in GRADES and len(grade) <= 2 and bool(rank.get("reason")),
                f"Missing or invalid rank: {label}")
        require(tracking["semantic_verified"] or grade[0] not in "SA",
                f"Ranks S and A require verified behavior: {label}")
        require((grade == "A") == ("missing_for_s" in rank) and set(rank.get("missing_for_s", [])) <= RANK_NEEDS
                and rank.get("missing_for_s") != [],
                f"Rank A, and only rank A, lists what is missing for S: {label}")
        example = entry["example"]
        if tracking["artifact_created"]:
            require(folder.is_dir(), f"Missing example folder: {label}")
            require((folder / "README.md").is_file(), f"Missing example instructions: {label}")
            require(bool(example["files"]), f"No artifact files declared: {label}")
            for relative in example["files"]:
                path = inside(relative)
                require(path.is_relative_to(folder), f"File outside example folder: {relative}")
                require(path.is_file() and path.stat().st_size > 0, f"Missing/empty artifact: {relative}")
            for field in ("semantic_goal", "validation_mode", "toolchain",
                          "run_or_check_command", "expected_result"):
                require(bool(example[field]), f"Missing {field}: {label}")
            require(bool(example.get("sources")), f"Missing primary sources: {label}")
            require(tracking["implementation_status"] != "not_started", f"Created but not started: {label}")
        else:
            require(not example["files"], f"Uncreated artifact declares files: {label}")
        if tracking["syntax_verified"] or tracking["semantic_verified"]:
            require(bool(tracking["verification_timestamp_utc"]), f"No check timestamp: {label}")
            require(bool(tracking["verification_platform"]), f"No check platform: {label}")
            require(bool(tracking["verification_log"]), f"No evidence log: {label}")
            log = inside(tracking["verification_log"])
            require(log.is_file() and log.stat().st_size > 0, f"Missing evidence: {label}")
            verified_hashes = tracking.get("verified_artifact_sha256")
            require(isinstance(verified_hashes, dict) and bool(verified_hashes),
                    f"No artifact hashes bound to the recorded verification: {label}")
            if documentary:
                evidence = json.loads(log.read_bytes())
                closure = evidence.get("documentary_closure", {})
                require(evidence.get("ordinal") == ordinal and evidence.get("syntax_verified") is True
                        and evidence.get("semantic_verified") is False
                        and evidence.get("artifact_sha256") == verified_hashes
                        and closure.get("corpus_runtime_executed") is False
                        and bool(closure.get("comparators")),
                        f"Missing or inconsistent documentary evidence: {label}")
            for relative, expected in verified_hashes.items():
                require(relative in example["files"], f"Verified file is not declared: {relative}")
                path = inside(relative)
                require(path.is_file() and digest(path) == expected,
                        f"Previously verified artifact changed; rerun its validator: {relative}")
    return tracker


def progress(tracker: dict) -> dict:
    states = [entry["tracking"] for entry in tracker["entries"]]
    created = sum(state["artifact_created"] for state in states)
    syntax = sum(state["syntax_verified"] for state in states)
    semantic = sum(state["semantic_verified"] for state in states)
    complete = sum(state["syntax_verified"] and state["semantic_verified"] for state in states)
    documentary = sum(state["verification_status"] == "documentary_closed" for state in states)
    resolved = complete + documentary
    return {
        "total": COUNT,
        "not_started": COUNT - created,
        "artifact_created": created,
        "syntax_verified": syntax,
        "semantic_verified": semantic,
        "documentary_closed": documentary,
        "resolved": resolved,
        "remaining": COUNT - resolved,
        "blocked": sum(bool(state["blockers"]) for state in states),
        "completion_percent": round(100 * complete / COUNT, 4),
        "artifact_created_percent": round(100 * created / COUNT, 4),
        "completion_basis": "syntax_verified AND semantic_verified",
    }


def cell(text: str) -> str:
    return text.replace("|", "\\|").replace("*", "\\*")


def needed_toolchain(entry: dict) -> str:
    text = entry["example"]["toolchain"]
    for pattern in NEEDED:
        match = pattern.match(text)
        if match:
            text = match.group("needed")
            break
    # Cells start with a capital letter; names such as mIRC keep their own case.
    if text.split(" ", 1)[0] in ("a", "an", "the"):
        text = text[0].upper() + text[1:]
    return text


def readme_with_status(tracker: dict) -> tuple[str, str]:
    current = README.read_bytes().decode("utf-8")
    require(current.count(RANK_START) == current.count(RANK_END) == 1
            and current.index(RANK_START) < current.index(RANK_END), "README rank markers are missing or out of order")
    head, rest = current.split(RANK_START)
    return current, f"{head}{RANK_START}\n{rank_section(tracker, 'docs/images/ranks')}\n{RANK_END}{rest.split(RANK_END)[1]}"


def counted(entry: dict) -> bool:
    """GitHub counts programming and markup languages, except the ones that Linguist groups under another name."""
    linguist = entry["linguist"]
    return linguist["type"] in ("programming", "markup") and linguist["group"] in (None, entry["name"])


def rank_section(tracker: dict, images: str) -> str:
    entries = tracker["entries"]
    groups = {grade: [entry for entry in entries if entry["tracking"]["rank"]["grade"][0] == grade] for grade in GRADES}
    valid = COUNT - len(groups["F"])
    total = sum(counted(entry) for entry in entries)
    lines = [f"**{COUNT} / {COUNT}** entries have a sample and a rank. **{valid}** have a valid check, from S to E. "
             f"The other {COUNT - valid} are at F.", "",
             "| Rank | What it means | Counted | Not counted | Total |", "| :---: | --- | ---: | ---: | ---: |"]
    for grade, meaning in GRADES.items():
        inside_count = sum(counted(entry) for entry in groups[grade])
        size = len(groups[grade])
        lines.append(f'| <img src="{images}/{grade}-turn.webp" width="48" height="48" alt="{grade}"> | {meaning} '
                     f"| {inside_count} | {size - inside_count} | {size} |")
    lines.append(f"| | **All** | **{total}** | **{COUNT - total}** | **{COUNT}** |")
    return "\n".join(lines)


def ranks_page(tracker: dict) -> str:
    entries = tracker["entries"]
    lines = ["# Ranks", "", "The rank says how strong the recorded check of a main sample is. "
             "It does not judge the language. `python tools/corpus.py refresh` rebuilds this page from the tracker.",
             "", rank_section(tracker, "images/ranks"), "", "## Rules", "",
             "- For data, configuration and markup, the result is seen when the program that the format is made for reads it correctly.",
             "- When a language or a format has a public standard and no single original program, an established implementation counts as A. GCC for C is an example.",
             "- A simulator or an emulator by the maker of the system counts as its real environment.",
             "- A translator whose product is a document, such as CSS, HTML or JSON, needs only that product. If the product is a program, the program must run.",
             "- A run does not count if the check itself adds something that the sample needs.",
             "- A plus or a minus marks a special case and is used only when its reason is written here.",
             "- Ranks C to E are valid checks by a program other than the original one. Rank F is not a check.",
             "", "The ranks were assigned on 2027-01-02 from the recorded evidence. No sample ran again for them."]
    for grade in GRADES:
        group = [entry for entry in entries if entry["tracking"]["rank"]["grade"][0] == grade and entry["tracking"]["rank"]["grade"] != "A"]
        if not group:
            continue
        lines += ["", "## Rank A, special cases" if grade == "A" else f"## Rank {grade} ({len(group)})", "",
                  "| Entry | Rank | Reason |", "| --- | --- | --- |"]
        for entry in group:
            link = "../" + quote(entry["folder"]) + "/README.md"
            rank = entry["tracking"]["rank"]
            lines.append(f"| #{entry['ordinal']:03d} [{cell(entry['name'])}]({link}) | {rank['grade']} | {cell(rank['reason'])} |")
    better = [entry for entry in entries if not entry["tracking"]["semantic_verified"]]
    lines += ["", f"## Original program still to run ({len(better)})", "",
              "These entries would get a better rank if this program ran the sample.", "",
              "| Entry | Rank | Original program | Obstacle |", "| --- | --- | --- | --- |"]
    for entry in better:
        link = "../" + quote(entry["folder"]) + "/README.md"
        lines.append(f"| #{entry['ordinal']:03d} [{cell(entry['name'])}]({link}) | {entry['tracking']['rank']['grade']} "
                     f"| {cell(needed_toolchain(entry))} | {cell(entry['tracking']['obstacle'])} |")
    close = [entry for entry in entries if len(entry["tracking"]["rank"].get("missing_for_s", [])) == 1]
    lines += ["", f"## Rank A, one step from S ({len(close)})", "", "| Entry | Missing |", "| --- | --- |"]
    for entry in close:
        link = "../" + quote(entry["folder"]) + "/README.md"
        lines.append(f"| #{entry['ordinal']:03d} [{cell(entry['name'])}]({link}) | {entry['tracking']['rank']['missing_for_s'][0]} |")
    return "\n".join(lines) + "\n"


def tracked_files() -> list[Path]:
    # Dependency installations/build products are not part of the deliverable.
    excluded = {".git", "__pycache__", "node_modules", ".venv", "build", "dist", ".tools", ".jac", ".jitted_scripts"}
    tracker = json.loads((ROOT / "tracking/languages_tracker.json").read_text(encoding="utf-8"))
    declared = {p for entry in tracker["entries"] for p in entry["example"]["files"]}
    declared.update(entry["tracking"]["verification_log"] for entry in tracker["entries"] if entry["tracking"]["verification_log"])
    files = []
    for path in ROOT.rglob("*"):
        relative = path.relative_to(ROOT)
        required = relative.as_posix() in declared
        if path.is_file() and path != ROOT / "SHA256SUMS.txt" and (required or not (set(relative.parts) & excluded)):
            files.append(path)
    return sorted(files, key=lambda path: path.relative_to(ROOT).as_posix())


def dex_with_ranks(tracker: dict) -> tuple[str, str]:
    """Return the Dex page as it is and with the ranks of the tracker. Entries of rank A are left out."""
    current = DEX.read_bytes().decode("utf-8")
    block = re.search(r'<script id="catalog-data" type="application/json">(.*?)</script>', current)
    require(bool(block), "The catalog data block of site/index.html is missing")
    shown = json.loads(block[1])["entries"]
    require(len(shown) == COUNT, "The Dex does not list every entry")
    for item, entry in zip(shown, tracker["entries"]):
        linguist = entry["linguist"]
        under = linguist["group"] if linguist["type"] in ("programming", "markup") and not counted(entry) else None
        require((item["number"], item["name"].casefold(), item["id"], item["type"], item.get("under"))
                == (entry["ordinal"], entry["name"].casefold(), linguist["language_id"], linguist["type"], under),
                f"The Dex entry does not match the tracker: {entry['name']}")
    ranked = [(str(entry["ordinal"]), entry["tracking"]["rank"]) for entry in tracker["entries"]
              if entry["tracking"]["rank"]["grade"] != "A"]
    data = json.dumps({"grades": GRADES, "entries": {number: rank["grade"] for number, rank in ranked},
                       "reasons": {number: rank["reason"] for number, rank in ranked if rank["grade"] != "S"}},
                      ensure_ascii=False, separators=(",", ":")).replace("<", "\\u003c")
    updated, found = re.subn(r'(<script id="rank-data" type="application/json">).*?(</script>)',
                             lambda match: match[1] + data + match[2], current)
    require(found == 1, "The rank data block of site/index.html is missing")
    return current, updated


def refresh(tracker: dict) -> None:
    current, updated = readme_with_status(tracker)
    if updated != current:
        README.write_bytes(updated.encode("utf-8"))
    RANKS.write_bytes(ranks_page(tracker).encode("utf-8"))
    page, updated = dex_with_ranks(tracker)
    if updated != page:
        DEX.write_bytes(updated.encode("utf-8"))
    (ROOT / "tracking/progress.json").write_text(
        json.dumps(progress(tracker), ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    manifest = "".join(f"{digest(path)}  {path.relative_to(ROOT).as_posix()}\n"
                       for path in tracked_files())
    (ROOT / "SHA256SUMS.txt").write_text(manifest, encoding="utf-8")


def check_manifest() -> None:
    manifest = ROOT / "SHA256SUMS.txt"
    require(manifest.is_file(), "Current corpus checksum manifest missing; run refresh")
    listed = []
    for line in manifest.read_text(encoding="utf-8").splitlines():
        expected, relative = line.split("  ", 1)
        path = inside(relative)
        require(path.is_file() and digest(path) == expected, f"Corpus checksum mismatch: {relative}")
        listed.append(relative)
    actual = [path.relative_to(ROOT).as_posix() for path in tracked_files()]
    require(listed == actual, "Checksum manifest does not match corpus files")


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("action", choices=("audit", "refresh"))
    args = parser.parse_args()
    tracker = load_and_audit()
    if args.action == "refresh":
        refresh(tracker)
    expected = progress(tracker)
    recorded = json.loads((ROOT / "tracking/progress.json").read_text(encoding="utf-8"))
    require(recorded == expected, "Progress counters are stale; run refresh")
    current, updated = readme_with_status(tracker)
    require(current == updated, "The README ranks are stale; run refresh")
    require(RANKS.is_file() and RANKS.read_bytes().decode("utf-8") == ranks_page(tracker), "docs/RANKS.md is stale; run refresh")
    page, updated = dex_with_ranks(tracker)
    require(page == updated, "The ranks in site/index.html are stale; run refresh")
    check_manifest()
    print(f"OK: {COUNT} canonical entries; immutable references, artifact files, evidence, counters, README status and checksums")
    print(json.dumps(expected, ensure_ascii=False, indent=2))
    print("Integrity checks do not compile or run language examples; consult each verification log.")


if __name__ == "__main__":
    try:
        main()
    except (ValueError, KeyError, OSError) as error:
        raise SystemExit(f"AUDIT FAILED: {error}")
