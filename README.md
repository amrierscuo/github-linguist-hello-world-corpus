# GitHub Linguist Hello World Corpus

[Open Linguist Dex](https://amrierscuo.github.io/github-linguist-hello-world-corpus/)

Explore GitHub Linguist through small examples and recorded verification evidence. The dashboard lists **578 names**, numbered **#001 through #578**, with search, language colors, and detail views that work on phones. It opens in the full list by default; Compact view shows 60 names per page.

The latest GitHub observation (2026-12-13) found **all 578 names** in the repository language statistics. Tree-sitter Query, which Linguist now classifies as data, is counted because its sample is marked detectable. These counts describe the snapshot and the observation.

## Corpus and reproducibility

The **836 canonical entries** follow the order of the frozen [`languages.yml`](reference/languages.yml) snapshot, from `#001 1C Enterprise` to `#836 xBase`. Directory numbers, dashboard numbers, and Linguist language IDs are separate identifiers.

Reference SHA-256: `183243e30496ba53f5f8743b0e39c9f0e0bccc5a32639f7b541cc2285db0e043`.

The reference contains 563 programming, 71 markup, 184 data, and 18 prose entries. Linguist groups the 634 programming and markup entries into the 578 names in the dashboard. The trackers record extension coverage separately.

| Recorded coverage | Count |
| --- | ---: |
| Canonical entries with an artifact or draft | 836 / 836 |
| Main samples with verified syntax | 834 / 836 |
| Main samples with verified behavior | 832 / 836 |
| Language and extension pairs with a file | 1749 / 1749 |
| Dex names reported in GitHub language statistics ([observation](tracking/GITHUB_CURRENT.md), 2026-12-13) | 578 / 578 |

Two main entries still need syntax verification, and four need semantic verification. An entry can appear in both tables when both stages remain incomplete.

### Syntax verification pending (2)

| Entry | Check needed | Blocker |
| --- | --- | --- |
| #179 [EQ](examples/%23179%20EQ/README.md) | Identify the native Jkop EQ compiler and compile `Greeting.eq`. | The compiler is `eqc` from the Eqela EDK, which is no longer distributed. Author sources support the syntax form (documentary only). |
| #253 [Glyph](examples/%23253%20Glyph/README.md) | Validate `hello.glf` with Pointwise and PWI_Glyph 2. | The Pointwise runtime is unavailable; a generic Tcl shell is not equivalent. |

### Semantic verification pending (4)

| Entry | Behavior to confirm | Blocker |
| --- | --- | --- |
| #119 [Clarion](examples/%23119%20Clarion/README.md) | Confirm the program exits naturally after the `Greeting` dialog closes. | Clarion2Java displayed the dialog, but the runner had to interrupt its session; native SoftVelocity Clarion remains untested. |
| #179 [EQ](examples/%23179%20EQ/README.md) | Call `Greeting.value()` in the native EQ harness and confirm the exact string. | `eqc` (Eqela EDK) is no longer distributed; syntax is pending too. |
| #253 [Glyph](examples/%23253%20Glyph/README.md) | Load PWI_Glyph and observe `puts` print `Hello, World!`. | Pointwise/PWI_Glyph is unavailable; syntax is pending too. |
| #465 [NetLinx](examples/%23465%20NetLinx/README.md) | Run the compiled program on an AMX controller and observe diagnostic0. | The official compiler accepted `hello.axs`; an AMX controller is needed for behavior. |

Every one of the 1749 language and extension pairs now has a file. Four of them are genuine third-party files used because the original tool cannot be obtained: VB6 `.Dsr`, Wolfram `.nbp`, and REALbasic `.rbres` and `.rbuistate`. Each variant folder documents the source and license.

Latest verification batch: **2026-12-15**. Independent, unofficial toolchains verified Jai and Stata sample syntax and behavior. The Stata check used OpenStat's bounded interpreter, not StataCorp's runtime. Clarion2Java accepted the unchanged Clarion source and displayed its expected dialog, but natural exit remains unverified; the native SoftVelocity toolchain was not tested. NetLinx behavior still needs a controller. The corpus now has 834 main examples with verified syntax and 832 with verified behavior. See the [Jai check](tracking/VERIFICATION_20261215_JAI.md), the [Stata check](tracking/VERIFICATION_20261215_STATA_OPENSTAT.md), the [Clarion check](tracking/VERIFICATION_20261215_CLARION.md), the [NetLinx check](tracking/VERIFICATION_20261213_NETLINX.md), and the [546-example checkpoint](tracking/VERIFICATION_20261105_TARGET546.md).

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
