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
| Main samples with verified syntax | 784 / 836 |
| Main samples with verified behavior | 773 / 836 |
| Language and extension pairs with a file | 1749 / 1749 |
| Dex names reported in GitHub language statistics ([observation](tracking/GITHUB_CURRENT.md), 2026-12-13) | 578 / 578 |

60 main entries still need syntax verification and 63 need behavior verification. The tables below list the six with open help requests; an entry can appear in both. The other 57 were reopened on 2026-12-18 because their only recorded run used an unofficial implementation: the [toolchain audit](tracking/AUDIT_20261218_OFFICIAL_TOOLCHAINS.md) lists each one with the official toolchain it needs.

### Syntax verification pending, help requested (5)

| Entry | Check needed | Blocker |
| --- | --- | --- |
| #119 [Clarion](examples/%23119%20Clarion/README.md) | Build `hello.clw` with SoftVelocity Clarion. | The native compiler is commercial and unavailable. Only an unofficial Clarion2Java 1.5 run is recorded, kept as reference evidence. |
| #179 [EQ](examples/%23179%20EQ/README.md) | Identify the native Jkop EQ compiler and compile `Greeting.eq`. | The compiler is `eqc` from the Eqela EDK, which is no longer distributed. Author sources support the syntax form (documentary only). |
| #253 [Glyph](examples/%23253%20Glyph/README.md) | Validate `hello.glf` with Pointwise and PWI_Glyph 2. | The Pointwise runtime is unavailable; a generic Tcl shell is not equivalent. |
| #330 [Jai](examples/%23330%20Jai/README.md) | Compile `hello.jai` with Thekla's official Jai compiler. | The official compiler is a closed beta. Only an unofficial Jacket 0.46.1 run is recorded, kept as reference evidence. |
| #683 [Stata](examples/%23683%20Stata/README.md) | Run `hello.do` in StataCorp Stata. | Stata is proprietary and no license is available. Only an unofficial OpenStat 0.1.0 run is recorded, kept as reference evidence. |

### Semantic verification pending, help requested (6)

| Entry | Behavior to confirm | Blocker |
| --- | --- | --- |
| #119 [Clarion](examples/%23119%20Clarion/README.md) | Confirm the program exits naturally after the `Greeting` dialog closes. | SoftVelocity Clarion unavailable; syntax is pending too. The unofficial Clarion2Java reference run showed the dialog but did not confirm natural exit. |
| #179 [EQ](examples/%23179%20EQ/README.md) | Call `Greeting.value()` in the native EQ harness and confirm the exact string. | `eqc` (Eqela EDK) is no longer distributed; syntax is pending too. |
| #253 [Glyph](examples/%23253%20Glyph/README.md) | Load PWI_Glyph and observe `puts` print `Hello, World!`. | Pointwise/PWI_Glyph is unavailable; syntax is pending too. |
| #330 [Jai](examples/%23330%20Jai/README.md) | Run the officially compiled program and confirm `Hello, World!` plus newline. | Official compiler unavailable (closed beta); syntax is pending too. |
| #465 [NetLinx](examples/%23465%20NetLinx/README.md) | Run the compiled program on an AMX controller and observe diagnostic0. | The official compiler accepted `hello.axs`; an AMX controller is needed for behavior. |
| #683 [Stata](examples/%23683%20Stata/README.md) | Confirm that Stata's log shows `Hello, World!`. | No StataCorp Stata license; syntax is pending too. |

### Routes to close the remaining entries

Checked on 2026-12-17. Each route uses the official or reference toolchain; none has been completed yet. Items marked "unconfirmed" come from secondary sources. Each entry has an open [help wanted issue](https://github.com/amrierscuo/github-linguist-hello-world-corpus/issues?q=is%3Aissue+label%3A%22help+wanted%22): if you have access to one of these tools, you can run the unchanged sample and post the result there.

| Entry | Official check | Route and current obstacle | Help wanted |
| --- | --- | --- | --- |
| #119 [Clarion](examples/%23119%20Clarion/README.md) | Build and run `hello.clw` with SoftVelocity Clarion for Windows. | SoftVelocity announced a free, non-expiring [Clarion Community Edition](https://clarionsharp.com/blog/?p=1748) in 2019 with limited database drivers, which a `MESSAGE` sample does not need. No public download link was found, so it must be requested from SoftVelocity; otherwise a commercial Clarion 12 license is needed. | [Issue 1](https://github.com/amrierscuo/github-linguist-hello-world-corpus/issues/1) |
| #179 [EQ](examples/%23179%20EQ/README.md) | Compile `Greeting.eq` with `eqc` from the Eqela EDK and call `Greeting.value()`. | The last public EDK (3.1.x, 2015) is no longer distributed. It was not found on eqela.com, `files.eqela.com` (Sling-era tools only), Docker Hub (the `eqela` images are Sling, eqelart and Sympathy) or the Internet Archive (only a login redirect was saved). Sling's `slingc` recognizes the `.eq` suffix but produced no output, so it is not a substitute. The remaining route is to ask the Eqela authors for an EDK copy. | [Issue 2](https://github.com/amrierscuo/github-linguist-hello-world-corpus/issues/2) |
| #253 [Glyph](examples/%23253%20Glyph/README.md) | Run `hello.glf` in Cadence Fidelity Pointwise batch mode with PWI_Glyph 2. | The [Pointwise trial](https://www.cadence.com/en_US/home/tools/system-analysis/computational-fluid-dynamics/pointwise.html) is arranged through a Cadence request form; a request has had no reply as of 2026-12-17. An academic Cadence OnCloud subscription is active, but Fidelity Pointwise does not start ([screenshots](docs/evidence/glyph-pointwise/README.md)). Alternatives: the [Cadence Academic Network](https://www.cadence.com/en_US/home/company/cadence-academic-network/university-software-program.html) offers renewable six-month Fidelity CFD self-licenses to verified students (whether Pointwise is included is unconfirmed), or the [Nordcad Fidelity CFD trial](https://www.nordcad.eu/try-or-buy/fidelity-cfd-trial/) through a reseller. | [Issue 3](https://github.com/amrierscuo/github-linguist-hello-world-corpus/issues/3) |
| #330 [Jai](examples/%23330%20Jai/README.md) | Compile and run `hello.jai` with Thekla's official Jai compiler. | The compiler is an invitation-only closed beta. Thekla planned to open the engine and language after *Order of the Sinking Star* (released 2026-10-08), but no public compiler release was confirmed as of 2026-12-17. Access by emailing Thekla is reported only anecdotally (unconfirmed). | [Issue 4](https://github.com/amrierscuo/github-linguist-hello-world-corpus/issues/4) |
| #465 [NetLinx](examples/%23465%20NetLinx/README.md) | Run the compiled `hello.axs` on a NetLinx master and read diagnostic output. | Syntax is already verified with the official compiler. Behavior needs a physical NetLinx controller: NetLinx Studio's [Virtual NetLinx Master](https://ekhavana.gitbooks.io/netlinx-studio-instruction-manual/file_transfer_operations/virtual_netlinx_master_transfers.html) only handles panel file transfers, and device emulation still needs a real master. A used or borrowed controller with diagnostics enabled would close it. | [Issue 5](https://github.com/amrierscuo/github-linguist-hello-world-corpus/issues/5) |
| #683 [Stata](examples/%23683%20Stata/README.md) | Run `stata -b do hello.do` in StataCorp Stata and read the log. | StataCorp grants short-term evaluation licenses through its [Evaluate Stata](https://www.stata.com/customer-service/evaluate-stata/) form after manual approval; an institutional campus license would also work. | [Issue 6](https://github.com/amrierscuo/github-linguist-hello-world-corpus/issues/6) |

Every one of the 1749 language and extension pairs now has a file. Three of them are genuine third-party files used because the original tool cannot be obtained: VB6 `.Dsr`, and REALbasic `.rbres` and `.rbuistate`. Wolfram `.nbp` is a minimal, unsigned Hello World notebook, because a signed Player notebook can no longer be produced. Each variant folder documents the source and license.

Policy change on **2026-12-17**: only a language's official or reference toolchain counts as verification. Jai, Stata and Clarion syntax were reopened as pending because their only recorded runs used independent, unofficial implementations (Jacket 0.46.1, OpenStat 0.1.0 and Clarion2Java 1.5). Those runs stay in the evidence logs as reference. On 2026-12-18 an [audit of every recorded toolchain](tracking/AUDIT_20261218_OFFICIAL_TOOLCHAINS.md) applied the same rule to 57 more entries: 55 are pending again, and Kusto and Eagle keep syntax checked with Microsoft's Kusto parser and the vendor EAGLE DTD but need behavior from the official tools. PLSQL now points to its Oracle AI Database 26ai Free run. A second pass the same day ran 19 samples with their official tools: SQL Server LocalDB, reg.exe, NSIS 3.11, Inno Setup 6.7.4, Chez Scheme, OpenRA, Shopify Liquid, Excel Power Query, LTspice, the Minecraft server, Arc 3.2, Adobe ColdFusion (two samples), a SourceMod server, Inferno Fourth Edition, BlackBox Component Builder 1.7.2, Excel's VBA editor and IIS Express with Classic ASP for syntax and behavior, and the Tabular Object Model for TMDL syntax. It reopened 10 more entries: 3 are fully pending and 7 keep syntax but need behavior from the official runtime. Latest verification batch: **2026-12-18**. NetLinx behavior still needs a controller. The corpus now has 784 main examples with verified syntax and 773 with verified behavior. See the [Jai reference run](tracking/VERIFICATION_20261215_JAI.md), the [Stata reference run](tracking/VERIFICATION_20261215_STATA_OPENSTAT.md), the [Clarion reference run](tracking/VERIFICATION_20261215_CLARION.md), the [NetLinx check](tracking/VERIFICATION_20261213_NETLINX.md), and the [546-example checkpoint](tracking/VERIFICATION_20261105_TARGET546.md).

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

GitHub's language statistics count recognized example bytes. The dashboard, documentation, trackers, logs, and support tools are excluded through `.gitattributes`. Data and prose keep their default Linguist behavior. Only Hello World samples are counted: helper scripts next to samples are excluded too, and the former Lean share experiment was removed on 2026-12-17.

## Licensing and attribution

The [MIT license](LICENSE) covers original project material. The [license scope](docs/LICENSING.md) distinguishes original material, imports, and trademarks. The Linguist reference retains its MIT license. Third party adaptations retain their licenses and notices in the relevant directories.

The dashboard includes **16 original logos with documented permissions**. The [attribution page](https://amrierscuo.github.io/github-linguist-hello-world-corpus/attributions.html) records their sources and conditions, along with the font and library licenses. The project MIT license does not cover logos, trademarks, or other third party material.

This project is independent of GitHub and the language authors. Names and logos identify the technologies and do not imply endorsement.
