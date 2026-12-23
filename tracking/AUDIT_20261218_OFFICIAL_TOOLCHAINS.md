# Toolchain audit, 2026-12-18

Since 2026-12-17 the corpus counts only a language's official or reference toolchain as verification. That rule had been applied only to Jai, Stata and Clarion. This audit read the recorded toolchain and evidence log of every verified main sample and applied the rule to all of them.

Main samples after the audit: **776 / 836** with verified syntax (was 831) and **773 / 836** with verified behavior (was 830). After the [second pass](#second-pass-later-on-2026-12-18): **788 / 836** and **778 / 836**. After the [third pass](#third-pass-github-actions-later-on-2026-12-18): **793 / 836** and **786 / 836**. After the [fourth pass](#fourth-pass-free-online-services-2026-12-19): **798 / 836** and **791 / 836**. After the [fifth pass](#fifth-pass-air-and-soong-on-github-hosted-runners-2026-12-20): **798 / 836** and **793 / 836**. After the [sixth pass](#sixth-pass-tools-that-need-no-account-2026-12-20): **800 / 836** and **797 / 836**. After the [seventh pass](#seventh-pass-cadsoft-eagle-2026-12-21): **800 / 836** and **798 / 836**. After the [eighth pass](#eighth-pass-salesforce-2026-12-21): **801 / 836** and **799 / 836**. After the [ninth pass](#ninth-pass-gamemaker-2026-12-21): **802 / 836** and **800 / 836**. After the [tenth pass](#tenth-pass-unity-2026-12-21): **804 / 836** and **802 / 836**. After the [eleventh pass](#eleventh-pass-a-contributors-clarion-run-2026-12-22): **805 / 836** and **803 / 836**. After the [twelfth pass](#twelfth-pass-world-of-warcraft-2026-12-22): **806 / 836** and **804 / 836**. After the [thirteenth pass](#thirteenth-pass-ibm-i-2026-12-22): **807 / 836** and **805 / 836**. After the [fourteenth pass](#fourteenth-pass-linden-lab-slua-2026-12-22): **808 / 836** and **806 / 836**. After the [fifteenth pass](#fifteenth-pass-vendor-parsers-2026-12-22): **810 / 836** and **806 / 836**. After the [sixteenth pass](#sixteenth-pass-bohemia-interactives-engine-source-2026-12-22): **811 / 836** and **807 / 836**. After the [seventeenth pass](#seventeenth-pass-vsi-openvms-2026-12-23): **813 / 836** and **809 / 836**.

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
