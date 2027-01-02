# Agent guide

This corpus helps agents locate small language examples, understand their native toolchains and see how strong each recorded check is. It also measures actual GitHub Linguist recognition. The public [Linguist Dex](https://amrierscuo.github.io/github-linguist-hello-world-corpus/) lists all 836 entries in two categories: the 578 names that GitHub counts in its statistics and the 258 entries that it does not count under their own name. GitHub Pages deploys only `site/`.

## Reference and identifiers

`reference/languages.yml` is the exact supplied snapshot with 836 entries. Its SHA-256 is `183243e30496ba53f5f8743b0e39c9f0e0bccc5a32639f7b541cc2285db0e043`. The upstream commit and publication date of that snapshot are unknown. Do not replace it with the latest upstream YAML.

| Identifier | Meaning | APL example |
| --- | --- | --- |
| `ordinal` | Stable position in this corpus's supplied YAML | `14`, shown as `#014` |
| `name` | Canonical YAML key | `APL` |
| `language_id` | GitHub Linguist's upstream identifier | `6` |
| `folder` | Exact relative path on disk | `examples/#014 APL` |
| `group` | Language that receives grouped GitHub statistics, when present | Separate from a corpus ID |

Folders keep their existing numbering. `F*` and `Pro*C` use `F∗` and `Pro∗C` in folder names for Windows compatibility. Names and paths may contain spaces, Unicode, `#`, apostrophes or shell metacharacters. Quote paths according to the shell, and encode URL fragments when constructing browser links.

## Query locally, including before GitHub search indexing

The lookup CLI needs Python 3.9 or newer and no packages or network. Run it from any working directory using its path. It verifies the frozen reference and binds metadata to the canonical order before returning results.

```sh
python tools/query_corpus.py
python tools/query_corpus.py APL --json
python tools/query_corpus.py "#014" --json
python tools/query_corpus.py --language-id 6 --json
python tools/query_corpus.py --name node --json
python tools/query_corpus.py --extension .h --json
python tools/query_corpus.py --filename Makefile --json
python tools/query_corpus.py --contains lean --json
python tools/query_corpus.py --type programming --rank D --json
```

With no filters it returns a summary. Exact name searches also accept upstream aliases and ignore case. Extension lookup ignores case and returns every matching canonical entry, retaining each original suffix. `--contains` searches names and aliases. `--type`, `--rank` and `--status` can narrow any lookup. The rank is the measure to use. `--status` reads the older flags, where `pending` means that the original program has not run the sample; `unverified` means that it has not even checked the syntax. No match exits with status 1; invalid arguments or inconsistent source metadata fail explicitly. JSON results include `match_count` and `entries`.

Each detailed result includes the exact README and declared file paths, toolchain, build and run/check commands, expected result, sources, status, blockers, existing verification log and verified file hashes. `extension_variants` holds each suffix's own instructions and flags. Some commands describe an IDE action or prerequisite environment. Inspect the README rather than passing such text directly to a shell. Lookup never executes returned commands or downloads runtimes.

For a compact inventory, use [tracking/agent_index.json](../tracking/agent_index.json). It contains one thin record per canonical entry and SHA-256 values for the source trackers and reference CSV. It is derived, not an alternative source of truth. Full commands, sources and logs remain in the existing tracker/example files.

```sh
python tools/query_corpus.py --check-index
python tools/query_corpus.py --write-index
```

`--check-index` detects stale metadata without writing. Use `--write-index` after an authorized tracker edit, then refresh the checksum manifest.

## Understand the states

The imported baseline has 836 entries with artifacts or drafts, 518 syntax-verified main samples and 468 semantically verified main samples. Those totals do not imply all 836 programs run. There are 368 entries with recorded blockers. [tracking/progress.json](../tracking/progress.json) and the lookup summary provide the current counters.

| Field | What it establishes |
| --- | --- |
| `artifact_created` | A declared file exists, possibly a draft, template or container |
| `syntax_verified` | The original, reference or established program accepted the specified sample/files |
| `semantic_verified` | Its recorded run or native semantic check met the declared goal. False does not mean unchecked: an independent program may have run the sample, and the rank says so |
| `verification_status: documentary_closed` | The Verse example has a recorded syntax check and a conclusion based on published UEFN runs of comparable code |
| `verification_log` and hashes | Evidence for exact recorded bytes and environment |
| `blockers` | Missing runtime, host, license, resources or unresolved validation |
| `obstacle` | One short sentence for the table of the [rank page](RANKS.md) that lists the original programs still to run; removed once the program has run |
| `rank` | Strength of the recorded check, from S to F, with its reason; the [rules](RANKS.md) explain each rank. Rank A also lists what is missing for S |

Read `validation_mode` and `semantic_goal`: a data format may have a parse/render goal rather than print to a console. A container or projectional model is not interchangeable with a textual program. Verification scope and platform matter. A check runs the sample as it is: if the check itself adds a function or a declaration that the sample needs, it does not count.

### Files that differ only in whitespace

A run counts only for the exact recorded bytes, with one exception. A run on a copy with a different SHA-256 also counts when all three conditions hold:

1. Only spaces, tabs, line endings or the end of the file differ. Code, strings and comments are the same.
2. The difference is fully known: applying it to the corpus file gives exactly the SHA-256 of the copy that ran.
3. That difference has no meaning in the language. Indentation in Python or tabs in a Makefile do not qualify.

The evidence log must record both hashes, the changes, a command that reproduces the second hash and why the difference has no meaning. The example's README must say that the file was not byte-identical. The official toolchain is still required. #119 Clarion is the first entry that uses this rule.

Documentary closure is available only for #750 Verse. The `resolved` counter includes the closure while `semantic_verified` continues to count observed checks. Run `python tools/query_corpus.py --ordinal 750 --json` to read the evidence record.

Extension coverage is separately tracked: the baseline has 1737 artifact-bearing pairs out of 1749 language/extension pairs. A byte-identical alias file is still pending its own check if the extension record says so. Some languages have no extensions and are recognized through filenames or other rules.

## Make a reviewable improvement

1. Query the target and read its README, tracker notes, blockers and primary sources.
2. Install or select the recorded toolchain only when needed and authorized. Keep runtime installations and build outputs outside tracked artifacts.
3. Edit the smallest appropriate example or variant. Preserve canonical IDs, folders and the frozen reference.
4. Run a meaningful syntax/semantic check in its stated environment. Save actual outputs, command, version, UTC timestamp, platform and SHA-256 values. State any partial success or blocker accurately.
5. Update the affected language and extension records consistently. Regenerate the relevant derived files, then the agent index and checksum manifest.
6. Run the audits and review the diff, including attribution, privacy and statistics exclusions.

The workflow [capture-screenshots.yml](../.github/workflows/capture-screenshots.yml), started by hand, runs the scripts of two folders on GitHub. The ones in [tools/official](../tools/official/) check main samples with the original program of their language or format. The ones in [tools/screenshots](../tools/screenshots/) run them in a graphical program and save a picture. Every script names the download, its version and its license. Read the terms of the program's maker before you publish a picture.

When extension records have changed, refresh their counters first:

```sh
python tools/extension_coverage.py refresh
```

Then refresh the index and manifest and run both audits:

```sh
python tools/query_corpus.py --write-index
python tools/query_corpus.py --check-index
python tools/corpus.py refresh
python tools/corpus.py audit
python tools/extension_coverage.py audit
```

The audits verify references, declared files, flags, hashes, counters, the ranks in the README, the rank page and the Dex, and manifest integrity. They do not rerun hundreds of toolchains and are not a replacement for an edited sample's native check.

## GitHub recognition and byte statistics

There are 563 programming, 71 markup, 184 data and 18 prose entries. Programming/markup supply 634 default candidates; the snapshot's groups aggregate those into 578 theoretical names. GitHub's actual detected names are a separate observation and can differ with its deployed Linguist version, shared suffixes, grouping and exclusions.

The frozen pre-experiment API observation recorded 569 languages and 259622 bytes at source commit `05dfed82885e7a03369f8d1b8a30a84831cf1e70`. Its complete result is [tracking/github_languages_baseline.json](../tracking/github_languages_baseline.json). A separately requested Lean share experiment later raised Lean to 13966 bytes (5.11176%) with a repeated Lean 4 file; it was removed on 2026-12-17 so that the statistics count only Hello World samples, and it remains in the Git history. Treat these as dated observations; query the API for the current state. The [current measurement](../tracking/GITHUB_CURRENT.md), from December 13, 2026, records 577 of 578 detected names and 4.88675% Lean. The full API response is [github_languages_current.json](../tracking/github_languages_current.json).

```sh
gh api repos/amrierscuo/github-linguist-hello-world-corpus/languages
gh api repos/amrierscuo/github-linguist-hello-world-corpus --jq '{private, default_branch, has_pages}'
```

Public read access is available. Do not extract or publish a token. Languages reports bytes, not LOC. The compact sidebar shows a few names and `Other`; the API returns all detected names. GitHub code-search indexing is separate from these byte statistics and can lag after a push. Local lookup works while web search is still indexing.

`.gitattributes` allows the actual source corpus under `examples/` to participate despite Linguist's default documentation rule for that folder. It excludes documentation, helper tools, tracker/index metadata and verification logs. Data/prose retain their default behavior. Do not count helper code toward the collection or use false `linguist-language` labels. Helper scripts next to samples, such as `check.cjs`, `compile.cjs` and `render.js`, are excluded as tools.

Further detail: [tracking/GITHUB_STATS.md](../tracking/GITHUB_STATS.md).

## Reuse, attribution and public assets

The root [MIT license](../LICENSE) applies to original project material. See [license scope and third-party exclusions](LICENSING.md). The imported Linguist reference retains [its MIT license](../LICENSES/GitHub-Linguist-MIT.txt). Third-party adaptations retain their own licensing and provenance within the example folders. Review the relevant example's sources and license before reuse.

The user authorized publication on 2026-10-09. The only logos in the public dashboard are 16 originals with documented permissions, sources, attribution and display conditions in [site/attributions.html](../site/attributions.html). Unapproved research logos and Windows folder icons remain in the separate local corpus. Keep logo bytes unchanged and preserve their individual terms. Official provenance alone does not grant redistribution permission. The Dex uses the 836 canonical folder ordinals.

The dashboard also includes screenshots, only for samples that show something in a window, a page or an image of their own. To add one, put an exact copy of the evidence image in `site/screenshots/`. Record the captions in the `screenshot-data` block of [site/index.html](../site/index.html), the caption, terms and notices in the attribution page, and the source and hash in [site/asset-sources.json](../site/asset-sources.json). Never cut an image when the maker requires complete screenshots.

Read the published rules of a program's maker before adding any screenshot, in the example folders and in `docs/evidence` as well. Leave the image out and record the result as text in these cases: the maker asks for permission first; the program's terms list the allowed uses and images are not among them; the image is cropped or shows third-party material and the maker does not allow that; or the rules leave the question open.
