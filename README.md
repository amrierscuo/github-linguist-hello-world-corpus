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

<!-- pending-samples:start -->
### Main samples still pending (63)

Syntax verified: **784 / 836**. Behavior verified: **773 / 836**. Each row is a main sample that still needs a check with its official or reference toolchain. `python tools/corpus.py refresh` rebuilds this table from the tracker, so a sample leaves it once both checks are recorded.

| Entry | Syntax | Behavior | Official toolchain needed |
| --- | --- | --- | --- |
| #001 [1C Enterprise](examples/%23001%201C%20Enterprise/README.md) | Pending | Pending | The 1C:Enterprise 8 platform |
| #002 [2-Dimensional Array](examples/%23002%202-Dimensional%20Array/README.md) | Pending | Pending | The Infinity Engine of the original BioWare games |
| #004 [ABAP](examples/%23004%20ABAP/README.md) | Pending | Pending | The SAP ABAP Platform |
| #005 [ABAP CDS](examples/%23005%20ABAP%20CDS/README.md) | Pending | Pending | The SAP ABAP Platform |
| #014 [APL](examples/%23014%20APL/README.md) | Pending | Pending | Dyalog APL or GNU APL |
| #019 [ActionScript](examples/%23019%20ActionScript/README.md) | Verified | Pending | Adobe Flash Player or the HARMAN AIR runtime |
| #028 [Altium Designer](examples/%23028%20Altium%20Designer/README.md) | Pending | Pending | Altium Designer |
| #034 [Apex](examples/%23034%20Apex/README.md) | Pending | Pending | A Salesforce org (Execute Anonymous) |
| #078 [BrighterScript](examples/%23078%20BrighterScript/README.md) | Verified | Pending | A Roku device |
| #079 [Brightscript](examples/%23079%20Brightscript/README.md) | Pending | Pending | A Roku device |
| #119 [Clarion](examples/%23119%20Clarion/README.md) | Pending | Pending | SoftVelocity Clarion for Windows |
| #154 [DIGITAL Command Language](examples/%23154%20DIGITAL%20Command%20Language/README.md) | Pending | Pending | OpenVMS |
| #168 [Dockerfile](examples/%23168%20Dockerfile/README.md) | Pending | Pending | Docker (docker build) |
| #179 [EQ](examples/%23179%20EQ/README.md) | Pending | Pending | The Jkop project's EQ compiler, eqc from the Eqela EDK |
| #180 [Eagle](examples/%23180%20Eagle/README.md) | Verified | Pending | Autodesk EAGLE |
| #233 [GSC](examples/%23233%20GSC/README.md) | Pending | Pending | The Call of Duty engine's own GSC compiler and runtime |
| #234 [Game Maker Language](examples/%23234%20Game%20Maker%20Language/README.md) | Pending | Pending | GameMaker |
| #237 [Genero 4gl](examples/%23237%20Genero%204gl/README.md) | Pending | Pending | Four Js Genero |
| #238 [Genero per](examples/%23238%20Genero%20per/README.md) | Pending | Pending | Four Js Genero |
| #253 [Glyph](examples/%23253%20Glyph/README.md) | Pending | Pending | Cadence Fidelity Pointwise with PWI_Glyph 2 |
| #296 [HolyC](examples/%23296%20HolyC/README.md) | Pending | Pending | TempleOS |
| #301 [IDL](examples/%23301%20IDL/README.md) | Pending | Pending | NV5 IDL |
| #321 [JASS](examples/%23321%20JASS/README.md) | Pending | Pending | Warcraft III |
| #330 [Jai](examples/%23330%20Jai/README.md) | Pending | Pending | Thekla's official Jai compiler and Basic module, a closed beta |
| #361 [Kit](examples/%23361%20Kit/README.md) | Pending | Pending | CodeKit |
| #365 [Kusto](examples/%23365%20Kusto/README.md) | Verified | Pending | Azure Data Explorer or the Kusto emulator |
| #370 [LSL](examples/%23370%20LSL/README.md) | Pending | Pending | Second Life |
| #399 [LookML](examples/%23399%20LookML/README.md) | Pending | Pending | Looker |
| #407 [MATLAB](examples/%23407%20MATLAB/README.md) | Pending | Pending | MATLAB |
| #423 [Max](examples/%23423%20Max/README.md) | Pending | Pending | Cycling '74 Max |
| #429 [Microsoft Developer Studio Project](examples/%23429%20Microsoft%20Developer%20Studio%20Project/README.md) | Pending | Pending | Microsoft Visual C++ 6.0 (Developer Studio) |
| #441 [Module Management System](examples/%23441%20Module%20Management%20System/README.md) | Pending | Pending | MMS on OpenVMS |
| #461 [NWScript](examples/%23461%20NWScript/README.md) | Verified | Pending | Neverwinter Nights: Enhanced Edition |
| #465 [NetLinx](examples/%23465%20NetLinx/README.md) | Verified | Pending | An AMX NetLinx controller |
| #488 [Oberon](examples/%23488%20Oberon/README.md) | Pending | Pending | An ETH Oberon system (Oberon-2 compiler) |
| #503 [OpenEdge ABL](examples/%23503%20OpenEdge%20ABL/README.md) | Pending | Pending | Progress OpenEdge |
| #525 [Papyrus](examples/%23525%20Papyrus/README.md) | Pending | Pending | The Papyrus compiler of Bethesda's Creation Kit |
| #554 [Pro\*C](examples/%23554%20Pro%E2%88%97C/README.md) | Pending | Pending | The Oracle Pro\*C/C++ precompiler |
| #560 [Propeller Spin](examples/%23560%20Propeller%20Spin/README.md) | Verified | Pending | A Parallax Propeller (P8X32A) chip |
| #579 [Quartus Simulation IP](examples/%23579%20Quartus%20Simulation%20IP/README.md) | Pending | Pending | Intel Quartus Prime |
| #580 [QuickBASIC](examples/%23580%20QuickBASIC/README.md) | Pending | Pending | Microsoft QuickBASIC |
| #593 [RPGLE](examples/%23593%20RPGLE/README.md) | Pending | Pending | The IBM i ILE RPG compiler |
| #614 [Rez](examples/%23614%20Rez/README.md) | Pending | Pending | Apple Rez (Xcode or MPW) |
| #629 [SAS](examples/%23629%20SAS/README.md) | Pending | Pending | SAS |
| #635 [SQF](examples/%23635%20SQF/README.md) | Pending | Pending | Arma 3 |
| #637 [SQLPL](examples/%23637%20SQLPL/README.md) | Pending | Pending | IBM Db2 |
| #655 [ShaderLab](examples/%23655%20ShaderLab/README.md) | Pending | Pending | Unity |
| #669 [Smali](examples/%23669%20Smali/README.md) | Verified | Pending | The Android Runtime (ART) |
| #675 [Soong](examples/%23675%20Soong/README.md) | Verified | Pending | Soong in an AOSP build |
| #683 [Stata](examples/%23683%20Stata/README.md) | Pending | Pending | StataCorp Stata, a licensed runtime |
| #696 [TI Program](examples/%23696%20TI%20Program/README.md) | Pending | Pending | TI's calculators or official TI software |
| #697 [TL-Verilog](examples/%23697%20TL-Verilog/README.md) | Verified | Pending | Redwood EDA SandPiper |
| #699 [TMDL](examples/%23699%20TMDL/README.md) | Verified | Pending | Power BI Desktop or Analysis Services |
| #707 [Talon](examples/%23707%20Talon/README.md) | Pending | Pending | Talon Voice |
| #734 [Unity3D Asset](examples/%23734%20Unity3D%20Asset/README.md) | Pending | Pending | The Unity Editor |
| #756 [Visual Basic 6.0](examples/%23756%20Visual%20Basic%206.0/README.md) | Pending | Pending | Microsoft Visual Basic 6.0 |
| #774 [Witcher Script](examples/%23774%20Witcher%20Script/README.md) | Pending | Pending | The Witcher 3 script compiler (game or REDkit) |
| #775 [Wolfram Language](examples/%23775%20Wolfram%20Language/README.md) | Pending | Pending | Wolfram Engine or Mathematica |
| #777 [World of Warcraft Addon Data](examples/%23777%20World%20of%20Warcraft%20Addon%20Data/README.md) | Pending | Pending | The World of Warcraft client |
| #787 [XPages](examples/%23787%20XPages/README.md) | Pending | Pending | HCL Domino |
| #821 [mIRC Script](examples/%23821%20mIRC%20Script/README.md) | Pending | Pending | mIRC |
| #824 [mupad](examples/%23824%20mupad/README.md) | Pending | Pending | MuPAD (MATLAB Symbolic Math Toolbox) |
| #829 [q](examples/%23829%20q/README.md) | Pending | Pending | KX kdb+ |
<!-- pending-samples:end -->

### Help wanted: routes for six entries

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

Policy change on **2026-12-17**: only a language's official or reference toolchain counts as verification. Jai, Stata and Clarion syntax were reopened as pending because their only recorded runs used independent, unofficial implementations (Jacket 0.46.1, OpenStat 0.1.0 and Clarion2Java 1.5). Those runs stay in the evidence logs as reference. On 2026-12-18 an [audit of every recorded toolchain](tracking/AUDIT_20261218_OFFICIAL_TOOLCHAINS.md) applied the same rule to 57 more entries: 55 are pending again, and Kusto and Eagle keep syntax checked with Microsoft's Kusto parser and the vendor EAGLE DTD but need behavior from the official tools. PLSQL now points to its Oracle AI Database 26ai Free run. A second pass the same day ran 19 samples with their official tools: SQL Server LocalDB, reg.exe, NSIS 3.11, Inno Setup 6.7.4, Chez Scheme, OpenRA, Shopify Liquid, Excel Power Query, LTspice, the Minecraft server, Arc 3.2, Adobe ColdFusion (two samples), a SourceMod server, Inferno Fourth Edition, BlackBox Component Builder 1.7.2, Excel's VBA editor and IIS Express with Classic ASP for syntax and behavior, and the Tabular Object Model for TMDL syntax. It reopened 10 more entries: 3 are fully pending and 7 keep syntax but need behavior from the official runtime. Latest verification batch: **2026-12-18**. NetLinx behavior still needs a controller. See the [Jai reference run](tracking/VERIFICATION_20261215_JAI.md), the [Stata reference run](tracking/VERIFICATION_20261215_STATA_OPENSTAT.md), the [Clarion reference run](tracking/VERIFICATION_20261215_CLARION.md), the [NetLinx check](tracking/VERIFICATION_20261213_NETLINX.md), and the [546-example checkpoint](tracking/VERIFICATION_20261105_TARGET546.md).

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
