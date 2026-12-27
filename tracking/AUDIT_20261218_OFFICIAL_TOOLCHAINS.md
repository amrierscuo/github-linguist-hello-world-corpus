# Toolchain audit, 2026-12-18

Since 2026-12-17 the corpus counts only a language's official or reference toolchain as verification. That rule had been applied only to Jai, Stata and Clarion. This audit read the recorded toolchain and evidence log of every verified main sample and applied the rule to all of them.

Main samples after the audit: **776 / 836** with verified syntax (was 831) and **773 / 836** with verified behavior (was 830). After the [second pass](#second-pass-later-on-2026-12-18): **788 / 836** and **778 / 836**. After the [third pass](#third-pass-github-actions-later-on-2026-12-18): **793 / 836** and **786 / 836**. After the [fourth pass](#fourth-pass-free-online-services-2026-12-19): **798 / 836** and **791 / 836**. After the [fifth pass](#fifth-pass-air-and-soong-on-github-hosted-runners-2026-12-20): **798 / 836** and **793 / 836**. After the [sixth pass](#sixth-pass-tools-that-need-no-account-2026-12-20): **800 / 836** and **797 / 836**. After the [seventh pass](#seventh-pass-cadsoft-eagle-2026-12-21): **800 / 836** and **798 / 836**. After the [eighth pass](#eighth-pass-salesforce-2026-12-21): **801 / 836** and **799 / 836**. After the [ninth pass](#ninth-pass-gamemaker-2026-12-21): **802 / 836** and **800 / 836**. After the [tenth pass](#tenth-pass-unity-2026-12-21): **804 / 836** and **802 / 836**. After the [eleventh pass](#eleventh-pass-a-contributors-clarion-run-2026-12-22): **805 / 836** and **803 / 836**. After the [twelfth pass](#twelfth-pass-world-of-warcraft-2026-12-22): **806 / 836** and **804 / 836**. After the [thirteenth pass](#thirteenth-pass-ibm-i-2026-12-22): **807 / 836** and **805 / 836**. After the [fourteenth pass](#fourteenth-pass-linden-lab-slua-2026-12-22): **808 / 836** and **806 / 836**. After the [fifteenth pass](#fifteenth-pass-vendor-parsers-2026-12-22): **810 / 836** and **806 / 836**. After the [sixteenth pass](#sixteenth-pass-bohemia-interactives-engine-source-2026-12-22): **811 / 836** and **807 / 836**. After the [seventeenth pass](#seventeenth-pass-vsi-openvms-2026-12-23): **813 / 836** and **809 / 836**. The [eighteenth pass](#eighteenth-pass-original-programs-2026-12-24) did not change the counts.

## How to tell what ran a sample

Each entry's `toolchain` field in [languages_tracker.json](languages_tracker.json) and its linked evidence log name the tool, version, commands, exit codes, output and the SHA-256 of the files that were checked. The corpus records these logs itself. Since the third pass, a manual GitHub Actions workflow, [verify-official.yml](../.github/workflows/verify-official.yml), also runs the samples whose official toolchain installs on GitHub-hosted runners; its run logs are public for a limited time, and the evidence logs keep their output. Anyone can rerun a sample whose official toolchain is free with the recorded commands, and the SHA-256 values show whether a file changed since its check.

## Reopened: syntax and behavior pending (55)

The only recorded run used an independent, unofficial implementation. It stays in the evidence log as reference and is not counted.

| Entry | Official toolchain needed | Unofficial reference run |
| --- | --- | --- |
| #001 [1C Enterprise](../examples/%23001%201C%20Enterprise/README.md) | The 1C:Enterprise 8 platform | OneScript 2.2.0 |
| #002 [2-Dimensional Array](../examples/%23002%202-Dimensional%20Array/README.md) | The Infinity Engine of the original BioWare games | GemRB 0.9.2, an open-source engine reimplementation (verified on 2026-12-20; see the [sixth pass](#sixth-pass-tools-that-need-no-account-2026-12-20)) |
| #004 [ABAP](../examples/%23004%20ABAP/README.md) | The SAP ABAP Platform | The abaplint runtime 2.14.33 |
| #005 [ABAP CDS](../examples/%23005%20ABAP%20CDS/README.md) | The SAP ABAP Platform | The abaplint transpiler 2.14.34 with SQLite |
| #014 [APL](../examples/%23014%20APL/README.md) (verified on 2026-12-18; see the [second pass](#second-pass-later-on-2026-12-18)) | Dyalog APL or GNU APL | dzaima/APL |
| #028 [Altium Designer](../examples/%23028%20Altium%20Designer/README.md) | Altium Designer | altiumts |
| #034 [Apex](../examples/%23034%20Apex/README.md) | A Salesforce org (Execute Anonymous) | The epex interpreter (verified on 2026-12-21; see the [eighth pass](#eighth-pass-salesforce-2026-12-21)) |
| #079 [Brightscript](../examples/%23079%20Brightscript/README.md) | A Roku device | The brs 0.45.0 community interpreter |
| #131 [ColdFusion](../examples/%23131%20ColdFusion/README.md) | Adobe ColdFusion | Lucee Express 6.2.9.4 |
| #132 [ColdFusion CFC](../examples/%23132%20ColdFusion%20CFC/README.md) | Adobe ColdFusion | Lucee Express 6.2.9.4 |
| #154 [DIGITAL Command Language](../examples/%23154%20DIGITAL%20Command%20Language/README.md) | OpenVMS | The OpenVMX V0.7-15 clone |
| #234 [Game Maker Language](../examples/%23234%20Game%20Maker%20Language/README.md) | GameMaker | The OpenGMK grammar with a small evaluator (verified on 2026-12-21; see the [ninth pass](#ninth-pass-gamemaker-2026-12-21)) |
| #237 [Genero 4gl](../examples/%23237%20Genero%204gl/README.md) | Four Js Genero | Aubit4GL |
| #238 [Genero per](../examples/%23238%20Genero%20per/README.md) | Four Js Genero | Aubit4GL fcompile |
| #296 [HolyC](../examples/%23296%20HolyC/README.md) (verified on 2026-12-18; see the [second pass](#second-pass-later-on-2026-12-18)) | TempleOS | Aiwnios 0.9.0 |
| #301 [IDL](../examples/%23301%20IDL/README.md) | NV5 IDL | GDL 1.0.4 (GNU Data Language) |
| #321 [JASS](../examples/%23321%20JASS/README.md) | Warcraft III | WurstScript 2.1.0 with an emulated debug callback |
| #361 [Kit](../examples/%23361%20Kit/README.md) (verified on 2026-12-19; see the [fourth pass](#fourth-pass-free-online-services-2026-12-19)) | CodeKit | grunt-codekit 1.2.1 |
| #370 [LSL](../examples/%23370%20LSL/README.md) | Second Life | Lummao 0.5.2 |
| #371 [LTspice Symbol](../examples/%23371%20LTspice%20Symbol/README.md) | LTspice | spicelib 1.6.4 |
| #389 [Liquid](../examples/%23389%20Liquid/README.md) | Shopify's Liquid reference implementation (Ruby gem) | LiquidJS 10.30.0 |
| #399 [LookML](../examples/%23399%20LookML/README.md) | Looker | lkml 1.3.7 with SQLite |
| #407 [MATLAB](../examples/%23407%20MATLAB/README.md) (verified on 2026-12-18; see the [third pass](#third-pass-github-actions-later-on-2026-12-18)) | MATLAB | GNU Octave 8.4.0 |
| #423 [Max](../examples/%23423%20Max/README.md) (verified on 2026-12-19; see the [fourth pass](#fourth-pass-free-online-services-2026-12-19)) | Cycling '74 Max | Pure Data with a Max message-graph adapter |
| #429 [Microsoft Developer Studio Project](../examples/%23429%20Microsoft%20Developer%20Studio%20Project/README.md) | Microsoft Visual C++ 6.0 (Developer Studio) | A custom VC6 project reader with GCC |
| #433 [MiniYAML](../examples/%23433%20MiniYAML/README.md) | OpenRA's own MiniYaml loader | cnc-formats 0.1.0-alpha.5 |
| #441 [Module Management System](../examples/%23441%20Module%20Management%20System/README.md) | MMS on OpenVMS | OpenVMX with MadGoat MMK |
| #503 [OpenEdge ABL](../examples/%23503%20OpenEdge%20ABL/README.md) | Progress OpenEdge | The Golden Code FWD 4.0.0 converter |
| #525 [Papyrus](../examples/%23525%20Papyrus/README.md) | The Papyrus compiler of Bethesda's Creation Kit | Caprica 0.3.0 |
| #549 [Power Query](../examples/%23549%20Power%20Query/README.md) | Microsoft Power Query (Excel or Power BI Desktop) | pqtools 0.8.0 |
| #554 [Pro*C](../examples/%23554%20Pro%E2%88%97C/README.md) (verified on 2026-12-18; see the [third pass](#third-pass-github-actions-later-on-2026-12-18)) | The Oracle Pro*C/C++ precompiler | PostgreSQL ECPG |
| #579 [Quartus Simulation IP](../examples/%23579%20Quartus%20Simulation%20IP/README.md) | Intel Quartus Prime | Icarus Verilog 12.0 with a Tcl fixture |
| #580 [QuickBASIC](../examples/%23580%20QuickBASIC/README.md) | Microsoft QuickBASIC | FreeBASIC 1.10.1 in QB mode |
| #593 [RPGLE](../examples/%23593%20RPGLE/README.md) | The IBM i ILE RPG compiler | JaRIKo 1.5.0 |
| #614 [Rez](../examples/%23614%20Rez/README.md) | Apple Rez (Xcode or MPW) | Retro68 Rez (verified on 2026-12-20; see the [sixth pass](#sixth-pass-tools-that-need-no-account-2026-12-20)) |
| #629 [SAS](../examples/%23629%20SAS/README.md) (verified on 2026-12-19; see the [fourth pass](#fourth-pass-free-online-services-2026-12-19)) | SAS | StatLang 0.2.0 |
| #635 [SQF](../examples/%23635%20SQF/README.md) | Arma 3 | SQF-VM 2.0.0 |
| #637 [SQLPL](../examples/%23637%20SQLPL/README.md) (verified on 2026-12-18; see the [third pass](#third-pass-github-actions-later-on-2026-12-18)) | IBM Db2 | HSQLDB 2.7.4 |
| #655 [ShaderLab](../examples/%23655%20ShaderLab/README.md) | Unity | ShaderLabParser 0.1.0 with glslang (verified on 2026-12-21; see the [tenth pass](#tenth-pass-unity-2026-12-21)) |
| #696 [TI Program](../examples/%23696%20TI%20Program/README.md) | TI's calculators or official TI software | ti842py |
| #699 [TMDL](../examples/%23699%20TMDL/README.md) (verified on 2026-12-18; see the [second pass](#second-pass-later-on-2026-12-18)) | Power BI Desktop or Analysis Services | sidemantic 0.13.1 with DuckDB |
| #702 [TSQL](../examples/%23702%20TSQL/README.md) | Microsoft SQL Server | AlaSQL 4.23.1 |
| #707 [Talon](../examples/%23707%20Talon/README.md) (verified on 2026-12-18; see the [second pass](#second-pass-later-on-2026-12-18)) | Talon Voice | A community tree-sitter grammar with a probe |
| #734 [Unity3D Asset](../examples/%23734%20Unity3D%20Asset/README.md) | The Unity Editor | UnityParser 1.0.0 (verified on 2026-12-21; see the [tenth pass](#tenth-pass-unity-2026-12-21)) |
| #741 [VBA](../examples/%23741%20VBA/README.md) (verified on 2026-12-18; see the [second pass](#second-pass-later-on-2026-12-18)) | Microsoft Office VBA | VBScript (cscript.exe) with a Debug fixture |
| #756 [Visual Basic 6.0](../examples/%23756%20Visual%20Basic%206.0/README.md) | Microsoft Visual Basic 6.0 | VB6 Studio Web 0.6.0 |
| #773 [Windows Registry Entries](../examples/%23773%20Windows%20Registry%20Entries/README.md) | Windows Registry Editor or reg.exe | reged from chntpw |
| #774 [Witcher Script](../examples/%23774%20Witcher%20Script/README.md) | The Witcher 3 script compiler (game or REDkit) | A tree-sitter WitcherScript grammar with a probe |
| #775 [Wolfram Language](../examples/%23775%20Wolfram%20Language/README.md) (verified on 2026-12-19; see the [fourth pass](#fourth-pass-free-online-services-2026-12-19)) | Wolfram Engine or Mathematica | Mathics3 10.0.1 |
| #777 [World of Warcraft Addon Data](../examples/%23777%20World%20of%20Warcraft%20Addon%20Data/README.md) | The World of Warcraft client | WoW Addon Sandbox 0.1.0 with Wasmoon |
| #787 [XPages](../examples/%23787%20XPages/README.md) | HCL Domino | Mojarra JSF 2.2.20 with an XPages tag mapping |
| #821 [mIRC Script](../examples/%23821%20mIRC%20Script/README.md) (verified on 2026-12-18; see the [second pass](#second-pass-later-on-2026-12-18)) | mIRC | Mirage 0.1.1 |
| #822 [mcfunction](../examples/%23822%20mcfunction/README.md) | Minecraft: Java Edition | MCFunction Interpreter 0.1.0 |
| #824 [mupad](../examples/%23824%20mupad/README.md) (verified on 2026-12-18; see the [third pass](#third-pass-github-actions-later-on-2026-12-18)) | MuPAD (MATLAB Symbolic Math Toolbox) | Giac 1.9.0 in MuPAD mode |
| #829 [q](../examples/%23829%20q/README.md) | KX kdb+ | PeachQ |

## Reopened: behavior pending, syntax kept (2)

| Entry | Syntax verified with | Behavior needs | Unofficial reference run |
| --- | --- | --- | --- |
| #180 [Eagle](../examples/%23180%20Eagle/README.md) | The vendor EAGLE 7.7.0 DTD | Autodesk EAGLE | eagle-viewer 1.0.0 (verified on 2026-12-21; see the [seventh pass](#seventh-pass-cadsoft-eagle-2026-12-21)) |
| #365 [Kusto](../examples/%23365%20Kusto/README.md) (verified on 2026-12-18; see the [third pass](#third-pass-github-actions-later-on-2026-12-18)) | Microsoft's Kusto.Language parser 12.4.1 | Azure Data Explorer or the Kusto emulator | chDB 3.7.1 (ClickHouse KQL compatibility) |

## Other corrections

- #520 [PLSQL](../examples/%23520%20PLSQL/README.md): the tracker still pointed to a MariaDB ORACLE-mode run. It now points to the Oracle AI Database 26ai Free 23.26.4 run of 2026-12-13, which ran the unchanged `hello.sql`.
- #431 [MiniD](../examples/%23431%20MiniD/README.md) stays verified: Croc is the renamed continuation of MiniD by its original author.
- #741 [VBA](../examples/%23741%20VBA/README.md): the `.frm` and `.cls` variants stay verified by Microsoft Excel (VBA 7.1). The main `hello.bas` was verified on 2026-12-18 with Excel's VBA editor; see the [second pass](#second-pass-later-on-2026-12-18).
- #787 [XPages](../examples/%23787%20XPages/README.md): the `.xsp.metadata` variant stays syntax-verified against HCL's official Domino DTD. The main sample is pending.

## Second pass, later on 2026-12-18

A second pass ran the official tools that can be obtained for free on Windows, and applied the rule to the entries the first pass had left as doubtful. Each run below used the unchanged main sample; its evidence log records the tool version, the commands, the output and the SHA-256 of the checked files. Variants were not part of these runs.

Main samples after the second pass: **788 / 836** with verified syntax and **778 / 836** with verified behavior.

### Verified with the official toolchain (23)

| Entry | Official toolchain run | Result | Superseded run |
| --- | --- | --- | --- |
| #014 [APL](../examples/%23014%20APL/README.md) | GNU APL 2.0 (SVN 3506M), native Windows build | Printed Hello, World! | dzaima/APL |
| #037 [Arc](../examples/%23037%20Arc/README.md) | Arc 3.2 (arclanguage.org) on Racket 9.3 | Printed Hello, World! | Anarki on Racket 8.18 |
| #121 [Classic ASP](../examples/%23121%20Classic%20ASP/README.md) | Microsoft IIS 10.0 Express 10.0.2002 with Classic ASP | GET /hello.asp: HTTP 200, text/plain, Hello, World! | Windows Script Host cscript.exe with a Response fixture |
| #131 [ColdFusion](../examples/%23131%20ColdFusion/README.md) | Adobe ColdFusion 2025.0.15 (developer profile) | HTTP 200, text/plain, Hello, World! | Lucee Express 6.2.9.4 |
| #132 [ColdFusion CFC](../examples/%23132%20ColdFusion%20CFC/README.md) | Adobe ColdFusion 2025.0.15 (developer profile) | hello() and hello("Reader") checked; HTTP 200, Hello, World! | Lucee Express 6.2.9.4 |
| #135 [Component Pascal](../examples/%23135%20Component%20Pascal/README.md) | BlackBox Component Builder 1.7.2 | Compiled; Hello.Say wrote Hello, World! to the Log | Gardens Point Component Pascal JVM v1.4.07 |
| #296 [HolyC](../examples/%23296%20HolyC/README.md) | TempleOS V5.03 (official ISO) in QEMU 11.2.0 | ExeFile printed Hello, World! | Aiwnios 0.9.0 |
| #314 [Inno Setup](../examples/%23314%20Inno%20Setup/README.md) | Inno Setup 6.7.4 (ISCC and the compiled setup) | Setup showed the Hello, World! message box when the wizard initialized | the Binary Refinery IFPS decoder |
| #371 [LTspice Symbol](../examples/%23371%20LTspice%20Symbol/README.md) | LTspice 26.2.1 | Netlisted in a schematic; symbol drawn with the visible value Hello, World! | spicelib 1.6.4 |
| #385 [Limbo](../examples/%23385%20Limbo/README.md) | Vita Nuova's Inferno Fourth Edition (20091218), hosted emu for Windows | limbo hello.b, then hello.dis printed Hello, World! | Infernode Limbo compiler and Dis VM |
| #389 [Liquid](../examples/%23389%20Liquid/README.md) | Shopify Liquid 5.14.1 (Ruby gem) on Ruby 4.0.10 | Three renders, strict parsing | LiquidJS 10.30.0 |
| #433 [MiniYAML](../examples/%23433%20MiniYAML/README.md) | OpenRA release-20250330 (OpenRA's MiniYaml loader) | Node Greeting with Text: Hello, World! | cnc-formats 0.1.0-alpha.5 |
| #460 [NSIS](../examples/%23460%20NSIS/README.md) | NSIS 3.11 | Installer showed the Hello, World! message box | makensis 3.09 build with a 7-Zip decompile |
| #549 [Power Query](../examples/%23549%20Power%20Query/README.md) | Power Query in Microsoft 365 Excel 16.0.20625.20232 | Query returned Hello, World! | pqtools 0.8.0 |
| #652 [Scheme](../examples/%23652%20Scheme/README.md) | Chez Scheme 10.4.1 | Printed Hello, World! | Racket 8.18 racket/base subset |
| #676 [SourcePawn](../examples/%23676%20SourcePawn/README.md) | SourceMod 1.12.0.7265 with Metamod:Source 1.12 on a Half-Life 2: Deathmatch dedicated server | Plugin printed Hello, World! on the server console | pysmx compatible VM |
| #699 [TMDL](../examples/%23699%20TMDL/README.md) | Power BI Desktop 2.161.851.0 (Analysis Services engine 17.0.103.16); syntax with Microsoft's Tabular Object Model 19.84.1 | EVALUATE ROW("Hello", Greeting[Hello]) returned Hello, World!; Validate() reported no errors | sidemantic 0.13.1 with DuckDB |
| #702 [TSQL](../examples/%23702%20TSQL/README.md) | Microsoft SQL Server 2022 LocalDB 16.0.1000.6 | One row, greeting = Hello, World! | AlaSQL 4.23.1 |
| #707 [Talon](../examples/%23707%20Talon/README.md) | Talon 1.0.0 with its Conformer D2 speech engine | mimic("hello world") typed Hello, World! into a text box | A community tree-sitter grammar with a probe |
| #741 [VBA](../examples/%23741%20VBA/README.md) | Microsoft Excel for Microsoft 365 16.0.20625.20232, VBA 7.1 editor | HelloWorld printed Hello, World! in the Immediate window | VBScript (cscript.exe) with a Debug fixture |
| #773 [Windows Registry Entries](../examples/%23773%20Windows%20Registry%20Entries/README.md) | Windows reg.exe 10.0.26100.8457 | reg query returned REG_SZ Hello, World! | reged from chntpw |
| #821 [mIRC Script](../examples/%23821%20mIRC%20Script/README.md) | mIRC 7.86 (evaluation copy, portable mode) | /hello wrote Hello, World! to the Status window | Mirage 0.1.1 |
| #822 [mcfunction](../examples/%23822%20mcfunction/README.md) | Minecraft: Java Edition 26.4.1 dedicated server | Storage corpus:hello held "Hello, World!" | MCFunction Interpreter 0.1.0 |

### Reopened: syntax and behavior pending (3)

The recorded run used an independent, unofficial implementation. It stays in the evidence log as reference and is not counted.

| Entry | Official toolchain needed | Unofficial reference run |
| --- | --- | --- |
| #168 [Dockerfile](../examples/%23168%20Dockerfile/README.md) (verified on 2026-12-18; see the [third pass](#third-pass-github-actions-later-on-2026-12-18)) | Docker (docker build) | Google Kaniko v1.23.2 |
| #233 [GSC](../examples/%23233%20GSC/README.md) | The Call of Duty engine's own GSC compiler and runtime | xensik GSC Tool 1.5.1.359 |
| #488 [Oberon](../examples/%23488%20Oberon/README.md) (verified on 2026-12-19; see the [fourth pass](#fourth-pass-free-online-services-2026-12-19)) | An ETH Oberon system (Oberon-2 compiler) | Vishap Oberon Compiler (voc) |

### Reopened: behavior pending, syntax kept (7)

Syntax was checked with the language's own compiler or parser. The behavior check did not use the official runtime, so it is kept as reference only.

| Entry | Syntax verified with | Behavior needs | Unofficial reference run |
| --- | --- | --- | --- |
| #019 [ActionScript](../examples/%23019%20ActionScript/README.md) (verified on 2026-12-20; see the [fifth pass](#fifth-pass-air-and-soong-on-github-hosted-runners-2026-12-20)) | Apache Flex 4.16.1 mxmlc | Adobe Flash Player or the HARMAN AIR runtime | Ruffle v0.7.1 |
| #078 [BrighterScript](../examples/%23078%20BrighterScript/README.md) | BrighterScript 0.73.5 (bsc) | A Roku device | brs 0.45.0 |
| #461 [NWScript](../examples/%23461%20NWScript/README.md) | The official NWScript compiler bundled with nwn.py 0.0.23 | Neverwinter Nights: Enhanced Edition | the nwn.py compatible NWScript VM (verified on 2026-12-20; see the [sixth pass](#sixth-pass-tools-that-need-no-account-2026-12-20)) |
| #560 [Propeller Spin](../examples/%23560%20Propeller%20Spin/README.md) | The original OpenSpin compiler | A Parallax Propeller (P8X32A) chip | spin2cpp 7.8.0 and GNU C (verified on 2026-12-20; see the [sixth pass](#sixth-pass-tools-that-need-no-account-2026-12-20)) |
| #669 [Smali](../examples/%23669%20Smali/README.md) (verified on 2026-12-18; see the [third pass](#third-pass-github-actions-later-on-2026-12-18)) | Smali 2.5.2 | The Android Runtime (ART) | dex2jar 2.4 on a JVM |
| #675 [Soong](../examples/%23675%20Soong/README.md) (verified on 2026-12-20; see the [fifth pass](#fifth-pass-air-and-soong-on-github-hosted-runners-2026-12-20)) | The AOSP Blueprint parser | Soong in an AOSP build | a minimal genrule fixture with Ninja 1.11.1 |
| #697 [TL-Verilog](../examples/%23697%20TL-Verilog/README.md) (verified on 2026-12-18; see the [third pass](#third-pass-github-actions-later-on-2026-12-18)) | The TL-X.org SVGen compiler fork 8b0a745130a3 | Redwood EDA SandPiper | Icarus Verilog on adapted SVGen output |

## Third pass: GitHub Actions, later on 2026-12-18

A third pass ran official toolchains that GitHub-hosted runners can install, with the manual workflow [verify-official.yml](../.github/workflows/verify-official.yml). Each job ran the unchanged main sample and printed the tool version, the sample's SHA-256 and the output. The evidence logs keep that output and link the public run. Running a job accepted, for that run, the license or terms of the tool it installs: Oracle Instant Client, IBM Db2 Community Edition, Microsoft's Kusto emulator, the Android SDK, MathWorks' terms for public projects, and Redwood EDA's SandPiper SaaS terms. Variants were not part of these runs.

Main samples after the third pass: **793 / 836** with verified syntax and **786 / 836** with verified behavior.

### Verified with the official toolchain on GitHub-hosted runners (8)

| Entry | Official toolchain run | Result | Superseded run |
| --- | --- | --- | --- |
| #168 [Dockerfile](../examples/%23168%20Dockerfile/README.md) | Docker Engine 28.0.4 (BuildKit) | docker run printed Hello, World! | Google Kaniko v1.23.2 |
| #365 [Kusto](../examples/%23365%20Kusto/README.md) | Kusto emulator for Linux, engine 1.0.9848.8634 | One row, greeting = Hello, World! | chDB 3.7.1 (ClickHouse KQL compatibility) |
| #407 [MATLAB](../examples/%23407%20MATLAB/README.md) | MATLAB R2026b Update 3 (also R2023b and R2021a) | Printed Hello, World! | GNU Octave 8.4.0 |
| #554 [Pro*C](../examples/%23554%20Pro%E2%88%97C/README.md) | Oracle Pro*C/C++ 23.26.4.0.0 (Instant Client 23.26.4) with GCC 13.3.0 | Precompiled; the program printed Hello, World! | PostgreSQL ECPG |
| #637 [SQLPL](../examples/%23637%20SQLPL/README.md) | IBM Db2 Community Edition 12.1.6.0 | CALL returned GREETING = Hello, World! | HSQLDB 2.7.4 |
| #669 [Smali](../examples/%23669%20Smali/README.md) | smali 2.5.2; Android Runtime of Android 14 (API 34) in the Android Emulator 37.3.10.0 | dalvikvm printed Hello, World! | dex2jar 2.4 on a JVM |
| #697 [TL-Verilog](../examples/%23697%20TL-Verilog/README.md) | Redwood EDA SandPiper 1.15 (sandpiper-saas 1.1.1), simulated with Verilator 5.020 | Simulation printed Hello, World! | Icarus Verilog on adapted SVGen output |
| #824 [mupad](../examples/%23824%20mupad/README.md) | MuPAD 23.2.0 kernel from MATLAB R2023b (also MuPAD 8.7.0 from R2021a), terminal mode | read("hello.mu") printed "Hello, World!" | Giac 1.9.0 in MuPAD mode |

### Tried on a GitHub-hosted runner, still pending (1)

| Entry | Official toolchain run | Result |
| --- | --- | --- |
| #614 [Rez](../examples/%23614%20Rez/README.md) | Apple Rez from Xcode 16.4 on macOS 15.8.3 | Stopped at `#include "Types.r"`: current Xcode ships no Types.r and no `'TEXT'` declaration, so that version needed MPW's Types.r. Verified on 2026-12-20 after the sample declared the type itself; see the [sixth pass](#sixth-pass-tools-that-need-no-account-2026-12-20). See also the [attempt log](../examples/%23614%20Rez/verification/native_20261218_rez_xcode_attempt.json). |

## Fourth pass: free online services, 2026-12-19

This pass runs main samples in official services that vendors offer free of charge to registered users. Account details are left out of the evidence logs.

Main samples after the fourth pass: **798 / 836** with verified syntax and **791 / 836** with verified behavior.

| Entry | Official toolchain run | Result | Superseded run |
| --- | --- | --- | --- |
| #629 [SAS](../examples/%23629%20SAS/README.md) | SAS 9.4 M9 in SAS OnDemand for Academics | Wrote Hello, World! in the log | StatLang 0.2.0 |
| #775 [Wolfram Language](../examples/%23775%20Wolfram%20Language/README.md) | Wolfram Language 15.0.1 in Wolfram Cloud 1.77.1 | Printed Hello, World! | Mathics3 10.0.1 |

### Desktop tools on GitHub-hosted runners (3)

Three more samples ran in desktop applications that need no account, with the manual workflow [verify-official.yml](../.github/workflows/verify-official.yml). Max and CodeKit ran as time-limited trials, under their vendors' terms.

| Entry | Official toolchain run | Result | Superseded run |
| --- | --- | --- | --- |
| #361 [Kit](../examples/%23361%20Kit/README.md) | CodeKit 3.38 | Compiled to `<p>Hello, World!</p>` | grunt-codekit 1.2.1 |
| #423 [Max](../examples/%23423%20Max/README.md) | Cycling '74 Max 9.2.2 for Windows | Printed Hello, World! in the Max Console | Pure Data with a Max message-graph adapter |
| #488 [Oberon](../examples/%23488%20Oberon/README.md) | ETH PlugIn Oberon 2.5 for Windows | Compiled; wrote Hello, World! to the Oberon log | Vishap Oberon Compiler (voc) |

## Fifth pass: AIR and Soong on GitHub-hosted runners, 2026-12-20

Two entries already had official syntax checks and lacked an official behavior check. Both ran with the manual workflow [verify-official.yml](../.github/workflows/verify-official.yml), without an account.

Main samples after the fifth pass: **798 / 836** with verified syntax and **793 / 836** with verified behavior.

| Entry | Official toolchain run | Result | Superseded behavior check |
| --- | --- | --- | --- |
| #019 [ActionScript](../examples/%23019%20ActionScript/README.md) | Adobe AIR SDK 51.5.1.3 for Windows | Compiled; showed Hello World on the stage | Ruffle v0.7.1 |
| #675 [Soong](../examples/%23675%20Soong/README.md) | Soong, AOSP branch android17-release | Generated hello.txt with Hello, World! | Genrule fixture with Ninja 1.11.1 |

## Sixth pass: tools that need no account, 2026-12-20

Four entries ran with the manual workflow [verify-official.yml](../.github/workflows/verify-official.yml), without an account.

Main samples after the sixth pass: **800 / 836** with verified syntax and **797 / 836** with verified behavior.

| Entry | Official toolchain run | Result | Superseded check |
| --- | --- | --- | --- |
| #002 [2-Dimensional Array](../examples/%23002%202-Dimensional%20Array/README.md) | Neverwinter Nights: Enhanced Edition dedicated server 8193.37-17 | Both cells read; joined they give Hello, World! | GemRB 0.9.2 |
| #461 [NWScript](../examples/%23461%20NWScript/README.md) | Neverwinter Nights: Enhanced Edition dedicated server 8193.37-17 | The server log shows Hello, World! | nwn.py compatible NWScript VM |
| #560 [Propeller Spin](../examples/%23560%20Propeller%20Spin/README.md) | OpenSpin 1.00.81 and Parallax's Propeller 1 Design, simulated with Verilator 5.020 | main returns Hello, World! | spin2cpp 7.8.0 and GNU C |
| #614 [Rez](../examples/%23614%20Rez/README.md) | Apple Rez and DeRez from Xcode 16.4 | Resource 'TEXT' (128) holds Hello, World! | Retro68 Rez |

- **2-Dimensional Array:** the header changed from 2DA V1.0 (Infinity Engine) to 2DA V2.0 (Aurora Engine). The server returned empty cells for the V1.0 file.
- **Propeller Spin:** the run used Parallax's own hardware description of the chip, not a physical chip.
- **Rez:** the sample now declares the `'TEXT'` type itself instead of including `Types.r`, which current Xcode no longer ships.
- **Microsoft Developer Studio Project (#429):** Visual Studio 2022 17.14 did not recognize the `.dsp` file ([run](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/50629064440)), so it stays pending.

## Seventh pass: CadSoft EAGLE, 2026-12-21

One entry ran with the manual workflow [verify-official.yml](../.github/workflows/verify-official.yml), without an account.

Main samples after the seventh pass: **800 / 836** with verified syntax and **798 / 836** with verified behavior.

| Entry | Official toolchain run | Result | Superseded check |
| --- | --- | --- | --- |
| #180 [Eagle](../examples/%23180%20Eagle/README.md) | CadSoft EAGLE 7.7.0 for Linux | The schematic shows Hello, World! on layer 97 | eagle-viewer 1.0.0 |

- **Source of the installer:** the vendor has withdrawn EAGLE 7.7.0. The run used the Internet Archive's copy of CadSoft's own download and checked its SHA-256 against an [independent list](https://woody.us.es/~chavez/eagle-7.7/SHA256SUMS).
- **Failed runs:** two earlier runs of the same job stopped in the test's own setup, before EAGLE opened the sample.

## Eighth pass: Salesforce, 2026-12-21

One entry ran in a free Salesforce account.

Main samples after the eighth pass: **801 / 836** with verified syntax and **799 / 836** with verified behavior.

| Entry | Official toolchain run | Result | Superseded check |
| --- | --- | --- | --- |
| #034 [Apex](../examples/%23034%20Apex/README.md) | Execute Anonymous in a Salesforce Developer Edition org (Trailhead Playground) | The assertion passes and the debug log shows Hello, World! | The epex interpreter |

## Ninth pass: GameMaker, 2026-12-21

One entry ran in the free GameMaker IDE on Windows, without an account.

Main samples after the ninth pass: **802 / 836** with verified syntax and **800 / 836** with verified behavior.

| Entry | Official toolchain run | Result | Superseded check |
| --- | --- | --- | --- |
| #234 [Game Maker Language](../examples/%23234%20Game%20Maker%20Language/README.md) | GameMaker LTS 2026 (IDE 2026.1.1.34, runtime 2026.1.1.30), Windows VM target | The Output window shows Hello, World! | The OpenGMK grammar with a small evaluator |

## Tenth pass: Unity, 2026-12-21

Two entries ran in the Unity Editor on Windows with a free Unity Personal license, which needs an account. The scene sample was corrected: without `serializedVersion: 6`, Unity dropped the object's name.

Main samples after the tenth pass: **804 / 836** with verified syntax and **802 / 836** with verified behavior.

| Entry | Official toolchain run | Result | Superseded check |
| --- | --- | --- | --- |
| #655 [ShaderLab](../examples/%23655%20ShaderLab/README.md) | Unity Editor 6000.7.1f1, Direct3D 12 | The shader compiles, the property is shown as Hello, World! and the pass draws its color | ShaderLabParser 0.1.0 with glslang |
| #734 [Unity3D Asset](../examples/%23734%20Unity3D%20Asset/README.md) | Unity Editor 6000.7.1f1 | The scene opens with an object named Hello, World! | UnityParser 1.0.0, on the file before the correction |

## Eleventh pass: a contributor's Clarion run, 2026-12-22

One entry was run by a contributor who answered the [help wanted issue](https://github.com/amrierscuo/github-linguist-hello-world-corpus/issues/1#issuecomment-7935926250).

Main samples after the eleventh pass: **805 / 836** with verified syntax and **803 / 836** with verified behavior.

| Entry | Official toolchain run | Result | Superseded check |
| --- | --- | --- | --- |
| #119 [Clarion](../examples/%23119%20Clarion/README.md) | SoftVelocity Clarion 11.1.0 build 13855 on Windows 10 | The message window shows Hello, World! and the exit code is 0 | Clarion2Java 1.5 |

- **Whitespace rule:** the copy that ran differs from the sample only in whitespace. The difference was reconstructed to the same SHA-256 and has no meaning in Clarion. The [rule](../docs/AGENT_GUIDE.md#files-that-differ-only-in-whitespace) is new and does not relax the need for an official toolchain.
- **Other pending entries:** the recorded blockers of all 34 pending entries were read again. No other entry was waiting for this reason.

## Twelfth pass: World of Warcraft, 2026-12-22

One entry ran in the World of Warcraft client with a free trial account. A person operated the game.

Main samples after the twelfth pass: **806 / 836** with verified syntax and **804 / 836** with verified behavior.

| Entry | Official toolchain run | Result | Superseded check |
| --- | --- | --- | --- |
| #777 [World of Warcraft Addon Data](../examples/%23777%20World%20of%20Warcraft%20Addon%20Data/README.md) | World of Warcraft 12.1.7.71586 retail client on Windows 11 | The client loads the add-on and the chat window shows Hello, World! | WoW Addon Sandbox 0.1.0 with Wasmoon, on the file before the update |

- **Sample update:** the client refused the earlier file because it declared interface 110200. The line now declares 120107; nothing else changed.

## Thirteenth pass: IBM i, 2026-12-22

One entry ran on PUB400.COM, a public IBM i server. It needs a free account and an email address.

Main samples after the thirteenth pass: **807 / 836** with verified syntax and **805 / 836** with verified behavior.

| Entry | Official toolchain run | Result | Superseded check |
| --- | --- | --- | --- |
| #593 [RPGLE](../examples/%23593%20RPGLE/README.md) | IBM ILE RPG 5770WDS V7R5M0 on IBM i 7.5 | Severity 00 and the job log shows DSPLY  Hello, World! | JaRIKo 1.5.0 |

- **Character set:** a first run showed a vertical bar instead of the exclamation mark. Compiling the unchanged source with `TGTCCSID(37)` fixed it.

## Fourteenth pass: Linden Lab SLua, 2026-12-22

One entry ran with a compiler that Linden Lab publishes on GitHub. It needs no Second Life account.

Main samples after the fourteenth pass: **808 / 836** with verified syntax and **806 / 836** with verified behavior.

| Entry | Official toolchain run | Result | Superseded check |
| --- | --- | --- | --- |
| #370 [LSL](../examples/%23370%20LSL/README.md) | Linden Lab SLua 0.751.0 on Windows 11 | `slua --lsl hello.lsl` prints Hello, World! | Lummao 0.5.2 |

- **Limit:** the script did not run inside Second Life. In the command-line program, `llOwnerSay` writes to standard output instead of the owner's chat.

## Fifteenth pass: vendor parsers, 2026-12-22

Two entries passed a syntax check with a parser that the vendor itself publishes. Both ran in a [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51170239201) and need no account. Neither program was run, so behavior stays pending.

Main samples after the fifteenth pass: **810 / 836** with verified syntax and **806 / 836** with verified behavior.

| Entry | Official syntax check | Result | Behavior still needs |
| --- | --- | --- | --- |
| #301 [IDL](../examples/%23301%20IDL/README.md) | Parser of NV5's IDL extension for VS Code 7.0.0 | No syntax error; one notice about an optional statement; two broken copies reported | NV5 IDL |
| #503 [OpenEdge ABL](../examples/%23503%20OpenEdge%20ABL/README.md) | Progress's CABL proparse 3.11.1 | Accepted; two broken copies rejected | Progress OpenEdge |

- **Brightscript, tried and not counted:** Roku's Static Channel Analysis tool 17.2.2 gave the same findings for the sample and for two copies with syntax errors. It checks channel requirements, not syntax, so #079 stays pending.

## Sixteenth pass: Bohemia Interactive's engine source, 2026-12-22

One entry ran with a program built from source code that Bohemia Interactive publishes on GitHub. It needs no Steam account and no game.

Main samples after the sixteenth pass: **811 / 836** with verified syntax and **807 / 836** with verified behavior.

| Entry | Official toolchain run | Result | Superseded check |
| --- | --- | --- | --- |
| #635 [SQF](../examples/%23635%20SQF/README.md) | PoseidonEvaluator from the Arma: Cold War Assault source, in a [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51179693393) | Prints [LOG] Hello, World! | SQF-VM 2.0.0 |

- **Limit:** This is the script engine of Arma: Cold War Assault, not Arma 3, and no game was started. In this command-line program, diag_log writes to standard output with a [LOG] prefix instead of the game's log file.
- **Control copies:** an earlier run of the job was marked failed because this engine reports no error for a missing square bracket. The final job uses unbalanced round brackets, which the engine rejects, and also keeps the square bracket copy, which prints nothing.

## Seventeenth pass: VSI OpenVMS, 2026-12-23

Two entries ran on VSI OpenVMS x86-64 V9.2-3, started from the disk image of VSI's free Community License Package in a QEMU virtual machine on Windows 11. The package is sent by email after a request form.

Main samples after the seventeenth pass: **813 / 836** with verified syntax and **809 / 836** with verified behavior.

| Entry | Official toolchain run | Result | Superseded check |
| --- | --- | --- | --- |
| #154 [DIGITAL Command Language](../examples/%23154%20DIGITAL%20Command%20Language/README.md) | DCL on VSI OpenVMS V9.2-3 | `@HELLO.COM` prints Hello, World! | The OpenVMX V0.7-15 clone |
| #441 [Module Management System](../examples/%23441%20Module%20Management%20System/README.md) | VSI MMS V4.0-5 on OpenVMS V9.2-3 | Target `HELLO` prints Hello, World! | OpenVMX with MadGoat MMK |

- **Transfer:** the samples were typed on the console and stored as stream_LF files. The SHA-256 computed on OpenVMS matches the published files.
- **Limit:** DCL continues after an error warning, so the final status of a broken copy can still be a success value. The recorded output shows the warnings.
- **Virtual machine:** QEMU's WHPX accelerator needed `hyperv=off`. With software emulation OpenVMS stopped during startup, and mounting an emulated CD crashed it, so no CD was used.

## Eighteenth pass: original programs, 2026-12-24

A new reading of the recorded toolchains found 47 verified entries whose program was established but independent: it was not made by the author of the language or format. The first audit had not said so. Two of them were even called official or original by mistake: Portugol Studio JS for Portugol and fabianishere/brainfuck for Brainfuck.

This pass ran 32 of the 47 again, unchanged, with the original program: the one made by the author or owner of the language or format, its reference implementation, or the software the format belongs to. All 32 gave the expected result. CWeb also ran again, because the text in its sample was translated into English.

Main samples after the eighteenth pass: **813 / 836** with verified syntax and **809 / 836** with verified behavior, as before.

The checks ran on GitHub-hosted runners: [Linux](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51672094366/job/159726783156), [macOS](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51672094366/job/159726783158) and [Windows](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51672094366/job/159726783167). The [script of each sample](../tools/official/) is published as it ran.

| Entry | Original program | Result | Earlier program |
| --- | --- | --- | --- |
| #077 [Brainfuck](../examples/%23077%20Brainfuck/README.md) | Urban Müller's interpreter bfi | Printed Hello, World! | fabianishere/brainfuck 2.7.3 |
| #094 [CODEOWNERS](../examples/%23094%20CODEOWNERS/README.md) | GitHub's own check of CODEOWNERS files | No errors; a copy without the @ sign had one | codeowners 0.9.0 |
| #101 [CWeb](../examples/%23101%20CWeb/README.md) | CTANGLE 4.8 and GCC 13.3.0 | Compiled; printed Hello, World! | CTANGLE of MiKTeX with GCC 13.3.0 |
| #149 [Cypher](../examples/%23149%20Cypher/README.md) | Neo4j Community Edition 5.26.35 | One row, greeting = Hello, World! | Kuzu 0.11.3 |
| #167 [DirectX 3D File](../examples/%23167%20DirectX%203D%20File/README.md) | Microsoft D3DX9 9.29.952.3111 | Frame HelloWorld with one triangle loaded | Assimp 5.3 |
| #189 [Eiffel](../examples/%23189%20Eiffel/README.md) | ISE EiffelStudio 26.09 | Compiled; printed Hello, World! | Gobo Eiffel 26.10 |
| #200 [FIGlet Font](../examples/%23200%20FIGlet%20Font/README.md) | FIGlet 2.2.5 | Drew Hello, World! with the font | pyfiglet 1.0.4 |
| #222 [G-code](../examples/%23222%20G-code/README.md) | Marlin 2.1.3 in its simulator | The simulated display showed Hello, World! | Klipper 0.13.0 |
| #230 [GEDCOM](../examples/%23230%20GEDCOM/README.md) | FamilySearch gedcom5-java 1.14.0 | Note N1 = Hello, World! | python-gedcom 1.1.0 |
| #254 [Glyph Bitmap Distribution Format](../examples/%23254%20Glyph%20Bitmap%20Distribution%20Format/README.md) | X.Org bdftopcf 1.1 and X server 21.1.12 | Font compiled; xmessage drew Hello, World! with it | FreeType through freetype-py 2.5.1 |
| #276 [HCL](../examples/%23276%20HCL/README.md) | HashiCorp hcldec 2.26.0 | message = Hello, World! | python-hcl2 7.3.1 |
| #297 [Hosts File](../examples/%23297%20Hosts%20File/README.md) | GNU C Library 2.39 | hello-world.example.invalid resolves to 192.0.2.1 | python-hosts 1.1.3 |
| #326 [JSON5](../examples/%23326%20JSON5/README.md) | json5 2.2.3 | greeting = Hello, World! | json5 for Python 0.16.0 |
| #418 [Markdown](../examples/%23418%20Markdown/README.md) | Markdown.pl 1.0.1 and cmark 0.30.2 | <h1>Hello, World!</h1> from both | markdown-it-py 4.2.0 |
| #452 [Mustache](../examples/%23452%20Mustache/README.md) | mustache 1.1.2 (Ruby gem) | Rendered Hello, World! | Pystache 0.6.8 |
| #507 [OpenStep Property List](../examples/%23507%20OpenStep%20Property%20List/README.md) | plutil of macOS 15.8.3 | greeting = Hello, World! | openstep-parser 2.0.3 |
| #508 [OpenType Feature File](../examples/%23508%20OpenType%20Feature%20File/README.md) | Adobe AFDKO 5.0.1 | Full name of the compiled font = Hello, World! | fontTools feaLib 4.66.1 |
| #510 [Org](../examples/%23510%20Org/README.md) | Org 9.6.15 in GNU Emacs 29.3 | Headline Hello, World! | orgparse 0.5 |
| #546 [Portugol](../examples/%23546%20Portugol/README.md) | Portugol Studio 2.7.4 | Printed Hello, World! | Portugol Studio JS |
| #616 [Rich Text Format](../examples/%23616%20Rich%20Text%20Format/README.md) | Microsoft Rich Edit 5.31.23.1231 | Text Hello, World! in Arial | striprtf 0.0.33 |
| #720 [Textile](../examples/%23720%20Textile/README.md) | PHP-Textile 4.1.20 | <p>Hello, <strong>World</strong>!</p> | python-textile 4.0.4 |
| #729 [Type Language](../examples/%23729%20Type%20Language/README.md) | tl-parser of TDLib | Compiled; constructor corpus.greeting#31a801fc | Telethon 1.42.0 |
| #738 [Untyped Plutus Core](../examples/%23738%20Untyped%20Plutus%20Core/README.md) | uplc 1.73.0.0 | (con string "Hello, World!") | Aiken 1.1.24 |
| #768 [WebVTT](../examples/%23768%20WebVTT/README.md) | W3C webvtt.js | Cue greeting, 0 to 2 s: Hello, World! | webvtt-py 0.5.1 |
| #771 [Wikitext](../examples/%23771%20Wikitext/README.md) | MediaWiki 1.47.1 | Heading Greeting, paragraph Hello, World! | mwparserfromhell 0.7.2 |
| #772 [Win32 Message File](../examples/%23772%20Win32%20Message%20File/README.md) | Microsoft mc.exe 10.0.26100.0 | FormatMessageW returned Hello, World! | GNU windmc 2.41.90 |
| #779 [X BitMap](../examples/%23779%20X%20BitMap/README.md) | X.Org bmtoa | 104 pixels that spell Hello, World! | Pillow 12.0.0 |
| #781 [X PixMap](../examples/%23781%20X%20PixMap/README.md) | libXpm 3.5.17 | Accepted by cxpm; sxpm drew Hello, World! | Pillow 12.3.0 |
| #784 [XCompose](../examples/%23784%20XCompose/README.md) | libX11 1.8.7 | Compose, h, w gave Hello, World! | libxkbcommon 1.6.0 |
| #786 [XML Property List](../examples/%23786%20XML%20Property%20List/README.md) | plutil of macOS 15.8.3 | greeting = Hello, World! | plistlib of Python |
| #811 [crontab](../examples/%23811%20crontab/README.md) | Vixie cron 3.0pl1 | cron ran the job at 09:00; its mail contained Hello, World! | python-crontab 3.4.0 |
| #815 [edn](../examples/%23815%20edn/README.md) | Clojure 1.12.0 | :greeting = Hello, World! | edn-format 0.8.0 |
| #828 [pkg-config](../examples/%23828%20pkg-config/README.md) | pkg-config 0.29.2 | greeting = Hello, World! | pkgconf 1.8.1 |

- **Changed samples:** GitHub refused the [CODEOWNERS](../examples/%23094%20CODEOWNERS/README.md) sample, because it named an invented e-mail address. It now names a real account. Telegram's compiler refused the [Type Language](../examples/%23729%20Type%20Language/README.md) sample, because it did not declare its string type. It now does.
- **Broken copies:** most programs refused a broken copy. For Brainfuck, Markdown, Org, Textile and Wikitext every text is valid, so a changed copy had to give another result. The GEDCOM library and the Rich Edit control accept damaged files without a message; both did not find the greeting in the broken copy. No broken copy was tried in the G-code simulator.
- **pkg-config:** the program recorded before calls itself pkg-config 1.8.1, but it is pkgconf, a replacement.

### Entries that keep an independent program (15)

**Rule, now written down:** an established independent program counts as the reference when it follows the published description of the language or format. The original program is preferred where it can reasonably be used. The table gives the reason for each entry.

| Entry | Program that ran the sample | About the original program |
| --- | --- | --- |
| #049 [B](../examples/%23049%20B/README.md) | BCause, a present-day B compiler | Bell Labs' own compilers ran on computers of around 1970. |
| #050 [B (Formal Method)](../examples/%23050%20B%20%28Formal%20Method%29/README.md) | ProB 1.16.1 | Atelier B, the industrial tool of the method, proves machines and translates them into code. The greeting appears only when the machine runs, and that is what ProB does. |
| #070 [BlitzBasic](../examples/%23070%20BlitzBasic/README.md) | Blitz3D NG 2.00 | Blitz Research's own Blitz3D is a free download that needs a click on its page. It was not tried. Blitz3D NG is its maintained open-source continuation. |
| #145 [Cue Sheet](../examples/%23145%20Cue%20Sheet/README.md) | cuetools 1.4.1 | The format comes from CDRWIN, a shareware program of the 1990s for writing discs on Windows. |
| #243 [Gerber Image](../examples/%23243%20Gerber%20Image/README.md) | PyGerber 2.4.3 | Ucamco's reference viewer is an online service, and the file would have to be uploaded to it. |
| #269 [Graph Modeling Language](../examples/%23269%20Graph%20Modeling%20Language/README.md) | NetworkX 3.5 | The format comes from Graphlet, a program of the University of Passau that is no longer available. |
| #386 [Linear Programming](../examples/%23386%20Linear%20Programming/README.md) | GLPK 5.0 | The format comes from CPLEX, a commercial product now owned by IBM. |
| #492 [Objective-C](../examples/%23492%20Objective-C/README.md) | GCC 13.3.0 | The sample uses the class Object of GCC's own runtime. Apple's runtime no longer offers it, so Apple's compiler would need another sample. |
| #493 [Objective-C++](../examples/%23493%20Objective-C%2B%2B/README.md) | GCC 13.3.0 | The same as #492. |
| #533 [Pic](../examples/%23533%20Pic/README.md) | GNU pic 1.23.0 | Brian Kernighan's pic comes with Unix and Plan 9. It was not tried. GNU pic is the version in use on today's Linux systems. |
| #548 [PostScript](../examples/%23548%20PostScript/README.md) | Ghostscript 10.02.1 | Adobe's interpreters run inside printers and paid programs. |
| #595 [RUNOFF](../examples/%23595%20RUNOFF/README.md) | rnotroff and groff | DIGITAL Standard Runoff is a part of OpenVMS. It was not tried in the OpenVMS run of 2026-12-23. |
| #686 [SubRip Text](../examples/%23686%20SubRip%20Text/README.md) | PySRT 1.1.2 | The format comes from SubRip, a Windows program that takes subtitles out of videos. Video players read the files. |
| #746 [Valve Data Format](../examples/%23746%20Valve%20Data%20Format/README.md) | vdf 3.4 for Python | Valve reads this format in Steam and in its games, which need an account. |
| #802 [ZAP](../examples/%23802%20ZAP/README.md) | ZAPF 1.9 | Infocom's own assembler, ZAP, was an internal tool for the company's DEC computers. ZAPF is the one in use today, from the same project as the compiler used for #803 ZIL. |

## Nineteenth pass: corrected samples, 2026-12-25

A review of the recorded evidence found four samples that their own programs refuse, although their behavior was recorded as verified. For two of them, the check itself had added the function that the sample called. A check like that says nothing about the sample, so it [no longer counts](../docs/AGENT_GUIDE.md#understand-the-states).

All four samples are corrected. They ran on GitHub-hosted runners: [CartoCSS, Opal and QuakeC](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51847328682/job/160291895938) in one job and [ZenScript](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51847866975/job/160293575225) in another. The [script of each sample](../tools/official/) is published as it ran.

| Entry | Program that ran the sample | What was wrong | Result now |
| --- | --- | --- | --- |
| #111 [CartoCSS](../examples/%23111%20CartoCSS/README.md) | carto 1.2.0 and Mapnik 3.1.0 | The label had no quotes of its own, so Mapnik refused the style. The former check only looked for the text in the compiled style. | Mapnik drew Hello, World! |
| #498 [Opal](../examples/%23498%20Opal/README.md) | Opal 1.8.3 | The sample called alert, which Opal alone does not have. The former check had added it. | Printed Hello, World! |
| #578 [QuakeC](../examples/%23578%20QuakeC/README.md) | id Software's qcc and Quake 1.09 | The sample did not have the system variables that the engine requires, and it greeted before any player was connected. The former check used an independent compiler and its virtual machine. | The player saw Hello, World! |
| #805 [ZenScript](../examples/%23805%20ZenScript/README.md) | CraftTweaker 4.1.20.718 for Minecraft 1.12.2 | The sample called println, which this version does not have. The former check had added it. | The log contained Hello, World! |

Each program refused the former version of its sample and a broken copy. QuakeC was one of the entries that keep an independent program; the table above no longer lists it.

The same review found 16 more entries whose recorded check is incomplete: for example, the greeting was not seen in the final program, or another program stood in for the real one. They have not run again yet.

Main samples after the nineteenth pass: **813 / 836** with verified syntax and **809 / 836** with verified behavior, as before.

## Twentieth pass: the entries with an incomplete check, 2026-12-27

The nineteenth pass named 16 entries whose recorded check was incomplete. Eleven of them could run without an account or a license to accept, and they ran on GitHub-hosted runners in [one workflow run](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/52119836674). Eight passed. The [script of each sample](../tools/official/) is published as it ran.

| Entry | Program that ran the sample | What the former check lacked | Result now |
| --- | --- | --- | --- |
| #007 [AGS Script](../examples/%23007%20AGS%20Script/README.md) | Editor and engine of Adventure Game Studio 3.6.3.17 | Only the compiler ran; no game was played. | The game showed Hello, World! in its message box ([job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/52119836674/job/161161894593)) |
| #070 [BlitzBasic](../examples/%23070%20BlitzBasic/README.md) | Blitz3D NG 2.00 | The program was compiled but did not run. The sample also closed its window at once; it now waits for a key. | The window showed Hello, World! ([job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/52119836674/job/161161894593)) |
| #147 [Cycript](../examples/%23147%20Cycript/README.md) | Cycript 0.9.594, the author's package for the Mac | A Linux build ran the file with a declaration of puts that the check had added. | Printed Hello, World! ([job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/52119836674/job/161161956244)) |
| #210 [Filterscript](../examples/%23210%20Filterscript/README.md) | Android's RenderScript compiler and Android 11 in the Android emulator | The kernel ran on Linux inside a test program. | The bytes of the kernel read Hello, World! on Android ([job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/52119836674/job/161161956363)) |
| #388 [Linux Kernel Module](../examples/%23388%20Linux%20Kernel%20Module/README.md) | Build system and module loader of Linux 7.0.0 | The module was built but not loaded. | The kernel log contained Hello, World! ([job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/52119836674/job/161161956370)) |
| #515 [Oz](../examples/%23515%20Oz/README.md) | Mozart 2.0.1 and its programming interface | A test program sent the text to the console. In the Browser, the former sample showed thirteen numbers; the greeting is now an atom. | The Browser showed 'Hello, World!' ([job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/52119836674/job/161161956325)) |
| #609 [Redirect Rules](../examples/%23609%20Redirect%20Rules/README.md) | Netlify's command line tool 27.33.0 | Only the parser read the rule; no server answered. | GET /hello answered 200 with Hello, World! ([job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/52119836674/job/161161956327)) |
| #613 [RenderScript](../examples/%23613%20RenderScript/README.md) | Android's RenderScript compiler and Android 11 in the Android emulator | The script ran on Linux inside a test program. | The system log contained Hello, World! 0  0x0 ([job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/52119836674/job/161161956395)) |

Each program also refused a broken copy of its sample. For AGS Script, BlitzBasic and Oz the greeting appears only in a window, so it was read by eye in the picture that is kept with the evidence. BlitzBasic ran with Blitz3D NG, not with the original program, and joins the entries that keep an independent program.

### Entries whose check is still incomplete (8)

These entries stay recorded as verified, with the limits that their pages describe. Nothing about them changed in this pass.

| Entry | Why the check is incomplete | Why it did not run now |
| --- | --- | --- |
| #009 [AL](../examples/%23009%20AL/README.md) | Microsoft's compiler compiled the file; an independent runner ran it. | Business Central runs in a container whose license must be accepted. |
| #164 [DenizenScript](../examples/%23164%20DenizenScript/README.md) | The Denizen core ran with a console adapter, without a Minecraft server. | A Minecraft server needs the Minecraft EULA. |
| #356 [KerboScript](../examples/%23356%20KerboScript/README.md) | The official kOS library ran the file in a test program. | kOS runs inside Kerbal Space Program, a paid game. |
| #360 [Kickstart](../examples/%23360%20Kickstart/README.md) | Only the Kickstart parser read the file. | A corrected sample was tried in the Fedora 45 installer. A picture of its screen shows the greeting, but the check could not read the text and its control did not run, so nothing was changed. |
| #397 [Logos](../examples/%23397%20Logos/README.md) | The file was preprocessed and compiled, not loaded into an app. | Theos built the tweak for the iOS Simulator, but the simulator did not start within 17 minutes. |
| #511 [OverPy](../examples/%23511%20OverPy/README.md) | Only the compiler's output was read. | The result runs inside Overwatch. |
| #610 [Redscript](../examples/%23610%20Redscript/README.md) | Only the compiler and a decompiler ran. | The result runs inside Cyberpunk 2077, a paid game. |
| #826 [nesC](../examples/%23826%20nesC/README.md) | A test platform stood in for a TinyOS mote. | TinyOS for the MicaZ mote does not compile with the AVR library of Ubuntu 24.04. |

Main samples after the twentieth pass: **813 / 836** with verified syntax and **809 / 836** with verified behavior, as before.
