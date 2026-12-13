# GitHub Linguist Hello World Corpus

[Open Linguist Dex](https://amrierscuo.github.io/github-linguist-hello-world-corpus/)

Explore GitHub Linguist through small examples and recorded verification evidence. The dashboard lists **578 names**, numbered **#001 through #578**, with search, language colors, and detail views that work on phones. It opens in the full list by default; Compact view shows 60 names per page.

The latest GitHub observation (2026-12-13) found **577 of the 578 names** in the repository language statistics. Tree-sitter Query is marked separately: Linguist now classifies it as data, which statistics leave out unless the file is marked detectable. These counts describe the snapshot and the observation.

## Corpus and reproducibility

The **836 canonical entries** follow the order of the frozen [`languages.yml`](reference/languages.yml) snapshot, from `#001 1C Enterprise` to `#836 xBase`. Directory numbers, dashboard numbers, and Linguist language IDs are separate identifiers.

Reference SHA-256: `183243e30496ba53f5f8743b0e39c9f0e0bccc5a32639f7b541cc2285db0e043`.

The reference contains 563 programming, 71 markup, 184 data, and 18 prose entries. Linguist groups the 634 programming and markup entries into the 578 names in the dashboard. The trackers record extension coverage separately.

| Recorded coverage | Count |
| --- | ---: |
| Canonical entries with an artifact or draft | 836 / 836 |
| Main samples with verified syntax | 830 / 836 |
| Main samples with verified behavior | 830 / 836 |
| Language and extension pairs with a file | 1745 / 1749 |
| Dex names reported in GitHub language statistics ([observation](tracking/GITHUB_CURRENT.md), 2026-12-13) | 577 / 578 |

Remaining main entries, easiest first. Syntax and behavior are unverified for all six.

| Entry | Still to do | Obstacle |
| --- | --- | --- |
| #119 [Clarion](examples/%23119%20Clarion/README.md) | Compile and run the program. | Commercial SoftVelocity IDE; a usable trial is not yet confirmed. |
| #683 [Stata](examples/%23683%20Stata/README.md) | Run the do-file and check the output. | Commercial; an evaluation copy must be requested from StataCorp. |
| #253 [Glyph](examples/%23253%20Glyph/README.md) | Load the script in Pointwise and check `puts`. | Cadence Fidelity Pointwise is commercial; trial only through sales. |
| #465 [NetLinx](examples/%23465%20NetLinx/README.md) | Compile `hello.axs` and run it on a controller. | AMX NetLinx Studio usually needs a dealer account; behavior needs an AMX controller. |
| #330 [Jai](examples/%23330%20Jai/README.md) | Compile and run the program. | The compiler is only available in a closed, invitation-only beta. |
| #179 [EQ](examples/%23179%20EQ/README.md) | Compile and run the program. | The `eqc` compiler is no longer distributed or archived anywhere found so far. |

Language and extension pairs still without a file (4 of 1749). Each variant folder documents the blocker.

| Entry | Extension | Still to do | Obstacle |
| --- | --- | --- | --- |
| #756 [Visual Basic 6.0](examples/%23756%20Visual%20Basic%206.0/README.md) | [`.Dsr`](examples/%23756%20Visual%20Basic%206.0/variants/dsr-56141c9c/README.md) | Save a DataReport designer from the VB6 IDE. | The VB6 IDE is no longer sold or distributed; the binary `.dsx` companion cannot be produced without it. |
| #587 [REALbasic](examples/%23587%20REALbasic/README.md) | [`.rbres`](examples/%23587%20REALbasic/variants/rbres-d3a6499f/README.md) | Export a resource file from REALbasic or Real Studio. | Old Real Studio releases are not offered for direct download; the format is binary. |
| #587 [REALbasic](examples/%23587%20REALbasic/README.md) | [`.rbuistate`](examples/%23587%20REALbasic/variants/rbuistate-7b025da0/README.md) | Let the REALbasic IDE save its UI state for a project. | Same IDE requirement; current Xojo writes `.xojo_uistate` instead. |
| #775 [Wolfram Language](examples/%23775%20Wolfram%20Language/README.md) | [`.nbp`](examples/%23775%20Wolfram%20Language/variants/nbp-033a34e8/README.md) | Save a Player notebook from Mathematica. | Needs a paid Wolfram product; no genuine `.nbp` was found in public repositories. |

Latest verification batch: **2026-12-12**. It added one main syntax and behavior check. The corpus now has 830 verified main examples. See the [recorded checks](tracking/VERIFICATION_20261212_830.md) and the [546-example checkpoint](tracking/VERIFICATION_20261105_TARGET546.md).

The [Verse example](examples/%23750%20Verse/README.md), previously closed by documentary evidence, now has a direct UEFN and Fortnite run. The [progress tracker](tracking/progress.json) records the resolved total.

Follow the README in each example directory for its commands, expected result, and limitations. An artifact can still be a draft. A syntax check confirms that the stated validator accepts the sample; behavioral verification also checks the intended result. The audits check recorded evidence, file hashes, and counts. Run the individual commands to reproduce an example's result.

[Verification status](tracking/STATUS.md), [verification batch evidence](tracking/RESUME_20261009.md), [extension coverage](tracking/EXTENSIONS.md), [GitHub language statistics](tracking/GITHUB_CURRENT.md).

## Find and verify examples

See [AGENTS.md](AGENTS.md) and the [agent guide](docs/AGENT_GUIDE.md). The [JSON index](tracking/agent_index.json) lists paths, toolchains, commands, evidence, and blockers without relying on GitHub code search.

```sh
python tools/query_corpus.py APL --json
python tools/query_corpus.py --extension .h --json
python tools/query_corpus.py --type programming --status pending --json
python tools/query_corpus.py --check-index
python tools/corpus.py audit
python tools/extension_coverage.py audit
```

The query tool lists commands without running them. Verification of the main sample does not certify its extension variants.

## Dashboard and GitHub language statistics

GitHub Pages serves the static `site/` directory through the [Pages workflow](.github/workflows/pages.yml). The dashboard serves its fonts and scrolling library locally, requires no installation, and respects reduced motion preferences.

GitHub's language statistics count recognized example bytes. The dashboard, documentation, trackers, logs, and support tools are excluded through `.gitattributes`. Data and prose keep their default Linguist behavior. The [Lean share experiment](experiments/lean-share/README.md) targets 5% and is separate from the 836 canonical entries.

## Licensing and attribution

The [MIT license](LICENSE) covers original project material. The [license scope](docs/LICENSING.md) distinguishes original material, imports, and trademarks. The Linguist reference retains its MIT license. Third party adaptations retain their licenses and notices in the relevant directories.

The dashboard includes **16 original logos with documented permissions**. The [attribution page](https://amrierscuo.github.io/github-linguist-hello-world-corpus/attributions.html) records their sources and conditions, along with the font and library licenses. The project MIT license does not cover logos, trademarks, or other third party material.

This project is independent of GitHub and the language authors. Names and logos identify the technologies and do not imply endorsement.
