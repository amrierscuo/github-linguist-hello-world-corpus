# GitHub Linguist Hello World Corpus

[Open Linguist Dex](https://amrierscuo.github.io/github-linguist-hello-world-corpus/) · [Screenshots](https://amrierscuo.github.io/github-linguist-hello-world-corpus/#screenshots)

Explore GitHub Linguist through small examples and recorded verification evidence. The dashboard lists **578 names**, numbered **#001 through #578**, with search, language colors, a rank for every sample, and detail views that work on phones. It opens in the full list by default; Compact view shows 60 names per page.

The latest GitHub observation (2026-12-13) found **all 578 names** in the repository language statistics. Tree-sitter Query, which Linguist now classifies as data, is counted because its sample is marked detectable. These counts describe the snapshot and the observation.

The corpus has 836 entries, and the Dex lists only the names that GitHub counts. The `type` line of `languages.yml` makes the first choice: `programming` and `markup` are in, `data` and `prose` are out. An entry that is out still has its sample, its check and its rank in the corpus.

![Oz and YAML in languages.yml with their line numbers, next to the same search in the Dex. Oz has the type programming and its stamp appears. YAML has the type data and the Dex answers Address unknown.](docs/images/dex-listed-or-not.png)

## Corpus and reproducibility

The **836 canonical entries** follow the order of the frozen [`languages.yml`](reference/languages.yml) snapshot, from `#001 1C Enterprise` to `#836 xBase`. Directory numbers, dashboard numbers, and Linguist language IDs are separate identifiers.

Reference SHA-256: `183243e30496ba53f5f8743b0e39c9f0e0bccc5a32639f7b541cc2285db0e043`. It is the [file of Linguist commit 538da05](https://github.com/github-linguist/linguist/blob/538da05f034fa5c83bd81df128d144e208898da3/lib/linguist/languages.yml) of September 21, 2026.

### How to read an entry

Each language is a block of lines in that file. The picture explains every line of [ASP.NET](https://github.com/github-linguist/linguist/blob/538da05f034fa5c83bd81df128d144e208898da3/lib/linguist/languages.yml#L185-L202) and says what the project does with it.

![The 18 lines of ASP.NET in languages.yml with their line numbers. A comment next to each line says what it means and how this project uses it.](docs/images/linguist-entry.png)

<details>
<summary>Other cases: a group, a file name, a first line, data and prose</summary>

Source lines: [HTML+ERB](https://github.com/github-linguist/linguist/blob/538da05f034fa5c83bd81df128d144e208898da3/lib/linguist/languages.yml#L3150-L3166), [Dockerfile](https://github.com/github-linguist/linguist/blob/538da05f034fa5c83bd81df128d144e208898da3/lib/linguist/languages.yml#L1814-L1829), [fish](https://github.com/github-linguist/linguist/blob/538da05f034fa5c83bd81df128d144e208898da3/lib/linguist/languages.yml#L9448-L9458), [Gemfile.lock](https://github.com/github-linguist/linguist/blob/538da05f034fa5c83bd81df128d144e208898da3/lib/linguist/languages.yml#L2576-L2584), [RDoc](https://github.com/github-linguist/linguist/blob/538da05f034fa5c83bd81df128d144e208898da3/lib/linguist/languages.yml#L6575-L6583).

![The blocks of HTML+ERB, Dockerfile, fish, Gemfile.lock and RDoc with their line numbers. Comments explain the lines that ASP.NET does not have.](docs/images/linguist-cases.png)

</details>

Each entry then has its Hello World. These are the samples of [ASP.NET](examples/%23017%20ASP.NET/README.md), [HTML+ERB](examples/%23283%20HTML%2BERB/README.md), [Dockerfile](examples/%23168%20Dockerfile/README.md) and [fish](examples/%23816%20fish/README.md).

![Four Hello World files with a comment on every line, the result and the program that showed it.](docs/images/hello-world-samples.png)

### Coverage

The reference contains 563 programming, 71 markup, 184 data, and 18 prose entries. Linguist groups the 634 programming and markup entries into the 578 names in the dashboard. The trackers record extension coverage separately.

| Recorded coverage | Count |
| --- | ---: |
| Canonical entries with an artifact or draft | 836 / 836 |
| Main samples with verified syntax | 813 / 836 |
| Main samples with verified behavior | 809 / 836 |
| Language and extension pairs with a file | 1749 / 1749 |
| Dex names reported in GitHub language statistics ([observation](tracking/GITHUB_CURRENT.md), 2026-12-13) | 578 / 578 |

### How strong each check is

<!-- ranks:start -->
Every main sample has a rank: **836 / 836**.

| Rank | What it means | Samples |
| :---: | --- | ---: |
| <img src="docs/images/ranks/S-turn.webp" width="48" height="48" alt="S"> | Everything in A, and a picture of the result, a public run that can be repeated, and a broken copy that was refused | 8 |
| <img src="docs/images/ranks/A-turn.webp" width="48" height="48" alt="A"> | The original, reference or an established program ran or read the sample, and the result was seen | 753 |
| <img src="docs/images/ranks/B-turn.webp" width="48" height="48" alt="B"> | The original program, but a partial check: outside its real environment, or only compiled or parsed | 16 |
| <img src="docs/images/ranks/C-turn.webp" width="48" height="48" alt="C"> | A compatible replacement, a fork or a continuation of the original program, and the result was seen | 20 |
| <img src="docs/images/ranks/D-turn.webp" width="48" height="48" alt="D"> | An independent program by someone else, and the result was seen | 26 |
| <img src="docs/images/ranks/E-turn.webp" width="48" height="48" alt="E"> | An independent program by someone else only compiled or read the sample | 8 |
| <img src="docs/images/ranks/F-turn.webp" width="48" height="48" alt="F"> | No valid check | 5 |
<!-- ranks:end -->

The [list of ranks](docs/RANKS.md) explains the rules and gives the reason for every sample outside rank A.

<!-- pending-samples:start -->
### Main samples still pending (27)

Syntax verified: **813 / 836**. Behavior verified: **809 / 836**. Each row is a main sample that still needs a check with its official or reference toolchain. `python tools/corpus.py refresh` rebuilds this table from the tracker, so a sample leaves it once both checks are recorded.

| Entry | Syntax | Behavior | Official toolchain needed | Obstacle |
| --- | --- | --- | --- | --- |
| #001 [1C Enterprise](examples/%23001%201C%20Enterprise/README.md) | Pending | Pending | The 1C:Enterprise 8 platform | The free training version is offered through a login or registration form |
| #004 [ABAP](examples/%23004%20ABAP/README.md) | Pending | Pending | The SAP ABAP Platform | SAP withdrew the downloadable ABAP Platform trial; no SAP system is available |
| #005 [ABAP CDS](examples/%23005%20ABAP%20CDS/README.md) | Pending | Pending | The SAP ABAP Platform | SAP withdrew the downloadable ABAP Platform trial; no SAP system is available |
| #028 [Altium Designer](examples/%23028%20Altium%20Designer/README.md) | Pending | Pending | Altium Designer | Commercial; the 30-day trial has not been requested |
| #078 [BrighterScript](examples/%23078%20BrighterScript/README.md) | Verified | Pending | A Roku device | No Roku device is available |
| #079 [Brightscript](examples/%23079%20Brightscript/README.md) | Pending | Pending | A Roku device | No Roku device is available; Roku's own analysis tool did not detect syntax errors |
| #179 [EQ](examples/%23179%20EQ/README.md) | Pending | Pending | The Jkop project's EQ compiler, eqc from the Eqela EDK | The Eqela EDK is no longer distributed ([details](#help-wanted-routes-for-five-entries)) |
| #233 [GSC](examples/%23233%20GSC/README.md) | Pending | Pending | The Call of Duty engine's own GSC compiler and runtime | No route with suitable license terms was found ([details](#routes-checked-without-an-account-two-more-entries)) |
| #237 [Genero 4gl](examples/%23237%20Genero%204gl/README.md) | Pending | Pending | Four Js Genero | Commercial; the 30-day evaluation license needs a registration form |
| #238 [Genero per](examples/%23238%20Genero%20per/README.md) | Pending | Pending | Four Js Genero | Commercial; the 30-day evaluation license needs a registration form |
| #253 [Glyph](examples/%23253%20Glyph/README.md) | Pending | Pending | Cadence Fidelity Pointwise with PWI_Glyph 2 | The academic Cadence subscription starts no application ([details](#help-wanted-routes-for-five-entries)) |
| #301 [IDL](examples/%23301%20IDL/README.md) | Verified | Pending | NV5 IDL | Commercial; no license is available to run the program |
| #321 [JASS](examples/%23321%20JASS/README.md) | Pending | Pending | Warcraft III | No copy of the game is available for this check |
| #330 [Jai](examples/%23330%20Jai/README.md) | Pending | Pending | Thekla's official Jai compiler and Basic module, a closed beta | Invitation-only closed beta ([details](#help-wanted-routes-for-five-entries)) |
| #399 [LookML](examples/%23399%20LookML/README.md) | Pending | Pending | Looker | Needs a Looker instance on Google Cloud, free only as a trial |
| #429 [Microsoft Developer Studio Project](examples/%23429%20Microsoft%20Developer%20Studio%20Project/README.md) | Pending | Pending | Microsoft Visual C++ 6.0 (Developer Studio) | Withdrawn by Microsoft; no official download |
| #465 [NetLinx](examples/%23465%20NetLinx/README.md) | Verified | Pending | An AMX NetLinx controller | No controller is available ([details](#help-wanted-routes-for-five-entries)) |
| #503 [OpenEdge ABL](examples/%23503%20OpenEdge%20ABL/README.md) | Verified | Pending | Progress OpenEdge | Commercial; the free classroom edition needs a Progress account |
| #525 [Papyrus](examples/%23525%20Papyrus/README.md) | Pending | Pending | The Papyrus compiler of Bethesda's Creation Kit | No copy of a Bethesda game with its Creation Kit is available for this check |
| #579 [Quartus Simulation IP](examples/%23579%20Quartus%20Simulation%20IP/README.md) | Pending | Pending | Intel Quartus Prime | The download requires an Altera login; no official tool was confirmed to read a `.sip` file on its own |
| #580 [QuickBASIC](examples/%23580%20QuickBASIC/README.md) | Pending | Pending | Microsoft QuickBASIC | Withdrawn by Microsoft; no official download |
| #683 [Stata](examples/%23683%20Stata/README.md) | Pending | Pending | StataCorp Stata, a licensed runtime | Commercial; an evaluation license needs approval ([details](#help-wanted-routes-for-five-entries)) |
| #696 [TI Program](examples/%23696%20TI%20Program/README.md) | Pending | Pending | TI's calculators or official TI software | No calculator is available and the software trial is unavailable ([details](#routes-checked-without-an-account-two-more-entries)) |
| #756 [Visual Basic 6.0](examples/%23756%20Visual%20Basic%206.0/README.md) | Pending | Pending | Microsoft Visual Basic 6.0 | Withdrawn by Microsoft; no official download |
| #774 [Witcher Script](examples/%23774%20Witcher%20Script/README.md) | Pending | Pending | The Witcher 3 script compiler (game or REDkit) | No copy of the game is available for this check |
| #787 [XPages](examples/%23787%20XPages/README.md) | Pending | Pending | HCL Domino | Commercial; no license or Domino server is available |
| #829 [q](examples/%23829%20q/README.md) | Pending | Pending | KX kdb+ | The community license bars disclosing test results without KX's written consent |
<!-- pending-samples:end -->

### Help wanted: routes for five entries

Checked between 2026-12-17 and 2026-12-24. Each route uses the official or reference toolchain; none has been completed yet. Items marked "unconfirmed" come from secondary sources. Each entry has an open [help wanted issue](https://github.com/amrierscuo/github-linguist-hello-world-corpus/issues?q=is%3Aissue+label%3A%22help+wanted%22): if you have access to one of these tools, you can run the unchanged sample and post the result there. #119 Clarion was closed this way.

| Entry | Official check | Route and current obstacle | Help wanted |
| --- | --- | --- | --- |
| #179 [EQ](examples/%23179%20EQ/README.md) | Compile `Greeting.eq` with `eqc` from the Eqela EDK and call `Greeting.value()`. | The last public EDK (3.1.x, 2015) is no longer distributed. It was not found on eqela.com, `files.eqela.com` (Sling-era tools only), Docker Hub (the `eqela` images are Sling, eqelart and Sympathy) or the Internet Archive (only a login redirect was saved). Sling's `slingc` recognizes the `.eq` suffix but produced no output, so it is not a substitute. Checked again on 2026-12-20 with the same result. The remaining route is to ask the Eqela authors for an EDK copy. | [Issue 2](https://github.com/amrierscuo/github-linguist-hello-world-corpus/issues/2) |
| #253 [Glyph](examples/%23253%20Glyph/README.md) | Run `hello.glf` in Cadence Fidelity Pointwise batch mode with PWI_Glyph 2. | The [Pointwise trial](https://www.cadence.com/en_US/home/tools/system-analysis/computational-fluid-dynamics/pointwise.html) is arranged through a Cadence request form; a request had no reply as of 2026-12-17. An academic Cadence OnCloud subscription is active, but no application starts from it, Fidelity Pointwise included ([details](docs/evidence/glyph-pointwise/README.md)). On 2026-12-23 the Cadence support portal refused a case because it requires Premium Support. Academic requests go through Cadence's University Program, and a request there was open on 2026-12-24. A [request to the Pointwise developers](https://github.com/pointwise/GlyphClientPython/issues/5) is also open. Alternatives: the [Cadence Academic Network](https://www.cadence.com/en_US/home/company/cadence-academic-network/university-software-program.html) offers renewable six-month Fidelity CFD self-licenses to verified students (whether Pointwise is included is unconfirmed), or the [Nordcad Fidelity CFD trial](https://www.nordcad.eu/try-or-buy/fidelity-cfd-trial/) through a reseller. | [Issue 3](https://github.com/amrierscuo/github-linguist-hello-world-corpus/issues/3) |
| #330 [Jai](examples/%23330%20Jai/README.md) | Compile and run `hello.jai` with Thekla's official Jai compiler. | The compiler is an invitation-only closed beta. Thekla planned to open the engine and language after *Order of the Sinking Star* (released 2026-10-08), but no public compiler release was confirmed as of 2026-12-17. Access by emailing Thekla is reported only anecdotally (unconfirmed). | [Issue 4](https://github.com/amrierscuo/github-linguist-hello-world-corpus/issues/4) |
| #465 [NetLinx](examples/%23465%20NetLinx/README.md) | Run the compiled `hello.axs` on a NetLinx master and read diagnostic output. | Syntax is already verified with the official compiler. Behavior needs a physical NetLinx controller: NetLinx Studio's [Virtual NetLinx Master](https://ekhavana.gitbooks.io/netlinx-studio-instruction-manual/file_transfer_operations/virtual_netlinx_master_transfers.html) only handles panel file transfers, and device emulation still needs a real master. A used or borrowed controller with diagnostics enabled would close it. | [Issue 5](https://github.com/amrierscuo/github-linguist-hello-world-corpus/issues/5) |
| #683 [Stata](examples/%23683%20Stata/README.md) | Run `stata -b do hello.do` in StataCorp Stata and read the log. | StataCorp grants short-term evaluation licenses through its [Evaluate Stata](https://www.stata.com/customer-service/stata-evaluation/) form after manual approval; an institutional campus license would also work. | [Issue 6](https://github.com/amrierscuo/github-linguist-hello-world-corpus/issues/6) |

### Routes checked without an account: two more entries

Checked on 2026-12-20 and 2026-12-21. These entries stay pending because no route was found that avoids an account, a purchase or unsuitable license terms.

| Entry | Official check | Current obstacle |
| --- | --- | --- |
| #233 [GSC](examples/%23233%20GSC/README.md) | Compile and run `hello.gsc` with a Call of Duty engine's own tools. | The [Black Ops III dedicated server](https://steamdb.info/app/545990/) downloads anonymously, but community guides compile scripts with the Black Ops III Mod Tools first. The [Mod Tools license](https://store.steampowered.com/eula/455130_eula_0) allows content only for the retail game and makes that content Activision's property, which does not suit a public corpus. The sample is also written for the Modern Warfare 3 engine (IW5), not for Black Ops III. |
| #696 [TI Program](examples/%23696%20TI%20Program/README.md) | Run the program on a TI-84 Plus calculator or in TI-SmartView CE. | [TI Connect CE](https://education.ti.com/en/products/computer-software/ti-connect-ce-sw.html) is free and needs no account, but it only edits and transfers programs. TI-SmartView CE can run them, but TI says its [trial](https://ti-enews-education.ti.com/84CE-SmartView-90-day-trial) is temporarily unavailable through the website. |

Every one of the 1749 language and extension pairs now has a file. Three of them are genuine third-party files used because the original tool cannot be obtained: VB6 `.Dsr`, and REALbasic `.rbres` and `.rbuistate`. Wolfram `.nbp` is a minimal, unsigned Hello World notebook, because a signed Player notebook can no longer be produced. Each variant folder documents the source and license.

Since **2026-12-17**, only a language's official or reference toolchain counts as verification. Runs with independent, unofficial implementations stay in the evidence logs as reference. An [audit of every recorded toolchain](tracking/AUDIT_20261218_OFFICIAL_TOOLCHAINS.md) applied this rule to the whole corpus and reopened the entries that did not meet it. Many have since been verified with vendor tools, hosted services, GitHub-hosted runners and a contributor's run.

Latest verification batch: **2026-12-27**, when eight entries whose check was incomplete ran with the real programs: AGS Script, BlitzBasic, Cycript, Filterscript, Linux Kernel Module, Oz, Redirect Rules and RenderScript ([list](tracking/AUDIT_20261218_OFFICIAL_TOOLCHAINS.md#twentieth-pass-the-entries-with-an-incomplete-check-2026-12-27)). The counts did not change. The [verification history](tracking/HISTORY.md) lists every batch by date.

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

GitHub Pages serves the static `site/` directory through the [Pages workflow](.github/workflows/pages.yml). The dashboard serves its fallback font, textures and scrolling library locally, requires no installation, and respects reduced motion preferences.

GitHub's language statistics count recognized example bytes. The dashboard, documentation, trackers, logs, and support tools are excluded through `.gitattributes`. Data and prose keep their default Linguist behavior. Only Hello World samples are counted: helper scripts next to samples are excluded too, and the former Lean share experiment was removed on 2026-12-17.

## Licensing and attribution

The [MIT license](LICENSE) covers original project material. The [license scope](docs/LICENSING.md) distinguishes original material, imports, and trademarks. The Linguist reference retains its MIT license. Third party adaptations retain their licenses and notices in the relevant directories.

The dashboard includes **16 original logos with documented permissions** and screenshots of sample output, shown under the terms of the makers of the programs. The [attribution page](https://amrierscuo.github.io/github-linguist-hello-world-corpus/attributions.html) records the sources and conditions of the logos and the screenshots, along with the font and library licenses. The project MIT license does not cover logos, screenshots, trademarks, or other third party material.

This project is independent of GitHub and the language authors. Names and logos identify the technologies and do not imply endorsement.
