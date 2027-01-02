# Ranks

The rank says how strong the recorded check of a main sample is. It does not judge the language. `python tools/corpus.py refresh` rebuilds this page from the tracker.

**836 / 836** entries have a sample and a rank. **831** have a valid check, from S to E. The other 5 are at F.

| Rank | What it means | Counted | Not counted | Total |
| :---: | --- | ---: | ---: | ---: |
| <img src="images/ranks/S-turn.webp" width="48" height="48" alt="S"> | Everything in A, and a picture of the result, a public run that can be repeated, and a broken copy that was refused | 5 | 3 | 8 |
| <img src="images/ranks/A-turn.webp" width="48" height="48" alt="A"> | The original, reference or an established program ran or read the sample, and the result was seen | 519 | 234 | 753 |
| <img src="images/ranks/B-turn.webp" width="48" height="48" alt="B"> | The original program, but a partial check: outside its real environment, or only compiled or parsed | 15 | 1 | 16 |
| <img src="images/ranks/C-turn.webp" width="48" height="48" alt="C"> | A compatible replacement, a fork or a continuation of the original program, and the result was seen | 17 | 3 | 20 |
| <img src="images/ranks/D-turn.webp" width="48" height="48" alt="D"> | An independent program by someone else, and the result was seen | 13 | 13 | 26 |
| <img src="images/ranks/E-turn.webp" width="48" height="48" alt="E"> | An independent program by someone else only compiled or read the sample | 7 | 1 | 8 |
| <img src="images/ranks/F-turn.webp" width="48" height="48" alt="F"> | No valid check | 2 | 3 | 5 |
| | **All** | **578** | **258** | **836** |

## Rules

- For data, configuration and markup, the result is seen when the program that the format is made for reads it correctly.
- When a language or a format has a public standard and no single original program, an established implementation counts as A. GCC for C is an example.
- A simulator or an emulator by the maker of the system counts as its real environment.
- A translator whose product is a document, such as CSS, HTML or JSON, needs only that product. If the product is a program, the program must run.
- A run does not count if the check itself adds something that the sample needs.
- A plus or a minus marks a special case and is used only when its reason is written here.
- Ranks C to E are valid checks by a program other than the original one. Rank F is not a check.

The ranks were assigned on 2027-01-02 from the recorded evidence. No sample ran again for them.

## Rank S (8)

| Entry | Rank | Reason |
| --- | --- | --- |
| #007 [AGS Script](../examples/%23007%20AGS%20Script/README.md) | S | The original, reference or an established program ran or read it, and the result was seen. |
| #101 [CWeb](../examples/%23101%20CWeb/README.md) | S | The original, reference or an established program ran or read it, and the result was seen. |
| #111 [CartoCSS](../examples/%23111%20CartoCSS/README.md) | S | The original, reference or an established program ran or read it, and the result was seen. |
| #210 [Filterscript](../examples/%23210%20Filterscript/README.md) | S | The original, reference or an established program ran or read it, and the result was seen. |
| #254 [Glyph Bitmap Distribution Format](../examples/%23254%20Glyph%20Bitmap%20Distribution%20Format/README.md) | S | The original, reference or an established program ran or read it, and the result was seen. |
| #515 [Oz](../examples/%23515%20Oz/README.md) | S | The original, reference or an established program ran or read it, and the result was seen. |
| #578 [QuakeC](../examples/%23578%20QuakeC/README.md) | S | The original, reference or an established program ran or read it, and the result was seen. |
| #781 [X PixMap](../examples/%23781%20X%20PixMap/README.md) | S | The original, reference or an established program ran or read it, and the result was seen. |

## Rank A, special cases

| Entry | Rank | Reason |
| --- | --- | --- |
| #119 [Clarion](../examples/%23119%20Clarion/README.md) | A- | The original Clarion ran the sample on a contributor's computer; this project did not repeat the run. |

## Rank B (16)

| Entry | Rank | Reason |
| --- | --- | --- |
| #009 [AL](../examples/%23009%20AL/README.md) | B | Microsoft's compiler compiled it; an independent engine, not Business Central, ran it. |
| #052 [BAML](../examples/%23052%20BAML/README.md) | B | The original SDK ran it, but a local test server stood in for the language model. |
| #078 [BrighterScript](../examples/%23078%20BrighterScript/README.md) | B | Only the original compiler checked it; the behavior ran on a third-party interpreter, not on a Roku device. |
| #164 [DenizenScript](../examples/%23164%20DenizenScript/README.md) | B | The original script core ran it with a console adapter, without a Minecraft server. |
| #301 [IDL](../examples/%23301%20IDL/README.md) | B | Only the original maker's parser checked it; IDL itself did not run. |
| #356 [KerboScript](../examples/%23356%20KerboScript/README.md) | B | The original compiler and virtual machine ran it outside Kerbal Space Program. |
| #370 [LSL](../examples/%23370%20LSL/README.md) | B | Linden Lab's own program ran it outside Second Life. |
| #397 [Logos](../examples/%23397%20Logos/README.md) | B | The original preprocessor processed it; a small test program ran the result outside iOS. |
| #465 [NetLinx](../examples/%23465%20NetLinx/README.md) | B | The original compiler compiled it; it did not run on an AMX controller. |
| #503 [OpenEdge ABL](../examples/%23503%20OpenEdge%20ABL/README.md) | B | Only the original maker's parser checked it; OpenEdge itself did not run. |
| #511 [OverPy](../examples/%23511%20OverPy/README.md) | B | The original compiler translated it; the result did not run inside Overwatch. |
| #610 [Redscript](../examples/%23610%20Redscript/README.md) | B | The original compiler compiled it; the result did not run inside Cyberpunk 2077. |
| #635 [SQF](../examples/%23635%20SQF/README.md) | B | The original script engine ran it outside the game. |
| #719 [TextMate Properties](../examples/%23719%20TextMate%20Properties/README.md) | B | The original settings parser read it outside the TextMate application. |
| #805 [ZenScript](../examples/%23805%20ZenScript/README.md) | B | CraftTweaker's own loader ran it without starting Minecraft. |
| #826 [nesC](../examples/%23826%20nesC/README.md) | B | The original compiler compiled it; a test platform stood in for a TinyOS mote. |

## Rank C (20)

| Entry | Rank | Reason |
| --- | --- | --- |
| #001 [1C Enterprise](../examples/%23001%201C%20Enterprise/README.md) | C | OneScript, a compatible engine, ran it; the 1C:Enterprise platform did not. |
| #035 [Apollo Guidance Computer](../examples/%23035%20Apollo%20Guidance%20Computer/README.md) | C | VirtualAGC, a modern rebuild of the assembler and the computer, ran it. |
| #049 [B](../examples/%23049%20B/README.md) | C | BCause, a modern compatible B compiler, compiled it and the program ran. |
| #070 [BlitzBasic](../examples/%23070%20BlitzBasic/README.md) | C | Blitz3D NG, the continuation of Blitz Research's Blitz3D, ran it. |
| #237 [Genero 4gl](../examples/%23237%20Genero%204gl/README.md) | C | Aubit4GL, a compatible compiler, ran it; Genero did not. |
| #431 [MiniD](../examples/%23431%20MiniD/README.md) | C | Croc, the successor of MiniD by the same author, ran it. |
| #492 [Objective-C](../examples/%23492%20Objective-C/README.md) | C | GCC and the GNU runtime ran it, not Apple's toolchain. |
| #493 [Objective-C++](../examples/%23493%20Objective-C%2B%2B/README.md) | C | GCC and the GNU runtime ran it, not Apple's toolchain. |
| #518 [PEG.js](../examples/%23518%20PEG.js/README.md) | C | Peggy, the successor of PEG.js, ran it. |
| #533 [Pic](../examples/%23533%20Pic/README.md) | C | GNU pic, a compatible rewrite of pic, drew it. |
| #548 [PostScript](../examples/%23548%20PostScript/README.md) | C | Ghostscript, a compatible interpreter, ran it, not Adobe's. |
| #580 [QuickBASIC](../examples/%23580%20QuickBASIC/README.md) | C | FreeBASIC in its QuickBASIC mode ran it; Microsoft QuickBASIC did not. |
| #605 [Rebol](../examples/%23605%20Rebol/README.md) | C | A maintained branch of Rebol 3 ran it. |
| #623 [Roff](../examples/%23623%20Roff/README.md) | C | GNU groff, a compatible rewrite of roff, formatted it. |
| #624 [Roff Manpage](../examples/%23624%20Roff%20Manpage/README.md) | C | GNU groff, a compatible rewrite of roff, formatted it. |
| #662 [Singularity](../examples/%23662%20Singularity/README.md) | C | Apptainer, the continuation of Singularity, built it and ran the result. |
| #726 [Turing](../examples/%23726%20Turing/README.md) | C | Turing+, a related compatible compiler, compiled it and the program ran. |
| #802 [ZAP](../examples/%23802%20ZAP/README.md) | C | ZAPF, a modern compatible assembler, assembled it, not Infocom's ZAP. |
| #803 [ZIL](../examples/%23803%20ZIL/README.md) | C | ZILF, a modern compatible compiler, compiled it, not Infocom's. |
| #836 [xBase](../examples/%23836%20xBase/README.md) | C | Harbour, a compatible compiler of the xBase family, compiled it and the program ran. |

## Rank D (26)

| Entry | Rank | Reason |
| --- | --- | --- |
| #004 [ABAP](../examples/%23004%20ABAP/README.md) | D | The independent abaplint runtime ran it; an SAP system did not. |
| #022 [Adobe Font Metrics](../examples/%23022%20Adobe%20Font%20Metrics/README.md) | D | The independent fontTools library read it, not a program by Adobe. |
| #050 [B (Formal Method)](../examples/%23050%20B%20%28Formal%20Method%29/README.md) | D | ProB, an independent animator, ran it, not Atelier B. |
| #054 [BBCode](../examples/%23054%20BBCode/README.md) | D | An independent Python library rendered it; the original forum software did not. |
| #079 [Brightscript](../examples/%23079%20Brightscript/README.md) | D | The independent brs interpreter ran it; a Roku device did not. |
| #145 [Cue Sheet](../examples/%23145%20Cue%20Sheet/README.md) | D | The independent cuetools read it, not CDRWIN. |
| #243 [Gerber Image](../examples/%23243%20Gerber%20Image/README.md) | D | The independent PyGerber library drew it. |
| #269 [Graph Modeling Language](../examples/%23269%20Graph%20Modeling%20Language/README.md) | D | The independent NetworkX library read it. |
| #330 [Jai](../examples/%23330%20Jai/README.md) | D | Jacket, an independent compiler, ran it; the original Jai compiler did not. |
| #386 [Linear Programming](../examples/%23386%20Linear%20Programming/README.md) | D | The independent GLPK solver read it, not CPLEX. |
| #404 [M3U](../examples/%23404%20M3U/README.md) | D | An independent Python library read it. |
| #421 [Mathematical Programming System](../examples/%23421%20Mathematical%20Programming%20System/README.md) | D | The independent HiGHS solver read it, not a program by IBM. |
| #457 [NL](../examples/%23457%20NL/README.md) | D | The independent SCIP solver read it, not AMPL. |
| #496 [Omgrofl](../examples/%23496%20Omgrofl/README.md) | D | An independent interpreter ran it. |
| #595 [RUNOFF](../examples/%23595%20RUNOFF/README.md) | D | An independent converter processed it, not Digital's RUNOFF. |
| #640 [STAR](../examples/%23640%20STAR/README.md) | D | The independent Gemmi library read it, and it covers only a part of STAR. |
| #641 [STL](../examples/%23641%20STL/README.md) | D | The independent Trimesh library read it, not a program by 3D Systems. |
| #683 [Stata](../examples/%23683%20Stata/README.md) | D | OpenStat, an independent interpreter, ran it; Stata did not. |
| #686 [SubRip Text](../examples/%23686%20SubRip%20Text/README.md) | D | The independent pysrt library read it, not SubRip. |
| #696 [TI Program](../examples/%23696%20TI%20Program/README.md) | D | The independent ti842py translator ran it; a TI calculator did not. |
| #701 [TSPLIB data](../examples/%23701%20TSPLIB%20data/README.md) | D | The independent tsplib95 library read it. |
| #746 [Valve Data Format](../examples/%23746%20Valve%20Data%20Format/README.md) | D | An independent Python library read it, not a program by Valve. |
| #756 [Visual Basic 6.0](../examples/%23756%20Visual%20Basic%206.0/README.md) | D | VB6 Studio Web, an independent project, ran it; Visual Basic 6.0 did not. |
| #762 [Wavefront Material](../examples/%23762%20Wavefront%20Material/README.md) | D | The independent Trimesh library read it, not a program by Wavefront. |
| #763 [Wavefront Object](../examples/%23763%20Wavefront%20Object/README.md) | D | The independent Trimesh library read it, not a program by Wavefront. |
| #829 [q](../examples/%23829%20q/README.md) | D | PeachQ, an independent implementation, ran it; kdb+ did not. |

## Rank E (8)

| Entry | Rank | Reason |
| --- | --- | --- |
| #005 [ABAP CDS](../examples/%23005%20ABAP%20CDS/README.md) | E | The independent abaplint tools read and translated it; an SAP system did not run it. |
| #028 [Altium Designer](../examples/%23028%20Altium%20Designer/README.md) | E | An independent library read it; Altium Designer did not open it. |
| #233 [GSC](../examples/%23233%20GSC/README.md) | E | An independent compiler compiled it; no game ran it. |
| #238 [Genero per](../examples/%23238%20Genero%20per/README.md) | E | The independent Aubit4GL form compiler compiled it; Genero did not. |
| #321 [JASS](../examples/%23321%20JASS/README.md) | E | The independent WurstScript parser read it. Its run used a game function supplied by the test, so the run does not count. |
| #399 [LookML](../examples/%23399%20LookML/README.md) | E | An independent parser read it. The query was then run outside Looker by the test, so that run does not count. |
| #525 [Papyrus](../examples/%23525%20Papyrus/README.md) | E | The independent Caprica compiler compiled it; no game ran it. |
| #774 [Witcher Script](../examples/%23774%20Witcher%20Script/README.md) | E | An independent grammar read it; no game ran it. |

## Rank F (5)

| Entry | Rank | Reason |
| --- | --- | --- |
| #179 [EQ](../examples/%23179%20EQ/README.md) | F | No program for this language could be found. |
| #253 [Glyph](../examples/%23253%20Glyph/README.md) | F | The original program could not be reached, and nothing else runs it. |
| #429 [Microsoft Developer Studio Project](../examples/%23429%20Microsoft%20Developer%20Studio%20Project/README.md) | F | Only a reader written for the test read it, so that run does not count. |
| #579 [Quartus Simulation IP](../examples/%23579%20Quartus%20Simulation%20IP/README.md) | F | Only a loader written for the test read it, so that run does not count. |
| #787 [XPages](../examples/%23787%20XPages/README.md) | F | It ran only with a tag mapping written for the test, so that run does not count. |

## Original program still to run (27)

These entries would get a better rank if this program ran the sample.

| Entry | Rank | Original program | Obstacle |
| --- | --- | --- | --- |
| #001 [1C Enterprise](../examples/%23001%201C%20Enterprise/README.md) | C | The 1C:Enterprise 8 platform | The free training version is offered through a login or registration form |
| #004 [ABAP](../examples/%23004%20ABAP/README.md) | D | The SAP ABAP Platform | SAP withdrew the downloadable ABAP Platform trial; no SAP system is available |
| #005 [ABAP CDS](../examples/%23005%20ABAP%20CDS/README.md) | E | The SAP ABAP Platform | SAP withdrew the downloadable ABAP Platform trial; no SAP system is available |
| #028 [Altium Designer](../examples/%23028%20Altium%20Designer/README.md) | E | Altium Designer | Commercial; the 30-day trial has not been requested |
| #078 [BrighterScript](../examples/%23078%20BrighterScript/README.md) | B | A Roku device | No Roku device is available |
| #079 [Brightscript](../examples/%23079%20Brightscript/README.md) | D | A Roku device | No Roku device is available; Roku's own analysis tool did not detect syntax errors |
| #179 [EQ](../examples/%23179%20EQ/README.md) | F | The Jkop project's EQ compiler, eqc from the Eqela EDK | The Eqela EDK is no longer distributed ([details](HELP_WANTED.md#help-wanted-routes-for-five-entries)) |
| #233 [GSC](../examples/%23233%20GSC/README.md) | E | The Call of Duty engine's own GSC compiler and runtime | No route with suitable license terms was found ([details](HELP_WANTED.md#routes-checked-without-an-account-two-more-entries)) |
| #237 [Genero 4gl](../examples/%23237%20Genero%204gl/README.md) | C | Four Js Genero | Commercial; the 30-day evaluation license needs a registration form |
| #238 [Genero per](../examples/%23238%20Genero%20per/README.md) | E | Four Js Genero | Commercial; the 30-day evaluation license needs a registration form |
| #253 [Glyph](../examples/%23253%20Glyph/README.md) | F | Cadence Fidelity Pointwise with PWI_Glyph 2 | The academic Cadence subscription starts no application ([details](HELP_WANTED.md#help-wanted-routes-for-five-entries)) |
| #301 [IDL](../examples/%23301%20IDL/README.md) | B | NV5 IDL | Commercial; no license is available to run the program |
| #321 [JASS](../examples/%23321%20JASS/README.md) | E | Warcraft III | No copy of the game is available for this check |
| #330 [Jai](../examples/%23330%20Jai/README.md) | D | Thekla's official Jai compiler and Basic module, a closed beta | Invitation-only closed beta ([details](HELP_WANTED.md#help-wanted-routes-for-five-entries)) |
| #399 [LookML](../examples/%23399%20LookML/README.md) | E | Looker | Needs a Looker instance on Google Cloud, free only as a trial |
| #429 [Microsoft Developer Studio Project](../examples/%23429%20Microsoft%20Developer%20Studio%20Project/README.md) | F | Microsoft Visual C++ 6.0 (Developer Studio) | Withdrawn by Microsoft; no official download |
| #465 [NetLinx](../examples/%23465%20NetLinx/README.md) | B | An AMX NetLinx controller | No controller is available ([details](HELP_WANTED.md#help-wanted-routes-for-five-entries)) |
| #503 [OpenEdge ABL](../examples/%23503%20OpenEdge%20ABL/README.md) | B | Progress OpenEdge | Commercial; the free classroom edition needs a Progress account |
| #525 [Papyrus](../examples/%23525%20Papyrus/README.md) | E | The Papyrus compiler of Bethesda's Creation Kit | No copy of a Bethesda game with its Creation Kit is available for this check |
| #579 [Quartus Simulation IP](../examples/%23579%20Quartus%20Simulation%20IP/README.md) | F | Intel Quartus Prime | The download requires an Altera login; no official tool was confirmed to read a `.sip` file on its own |
| #580 [QuickBASIC](../examples/%23580%20QuickBASIC/README.md) | C | Microsoft QuickBASIC | Withdrawn by Microsoft; no official download |
| #683 [Stata](../examples/%23683%20Stata/README.md) | D | StataCorp Stata, a licensed runtime | Commercial; an evaluation license needs approval ([details](HELP_WANTED.md#help-wanted-routes-for-five-entries)) |
| #696 [TI Program](../examples/%23696%20TI%20Program/README.md) | D | TI's calculators or official TI software | No calculator is available and the software trial is unavailable ([details](HELP_WANTED.md#routes-checked-without-an-account-two-more-entries)) |
| #756 [Visual Basic 6.0](../examples/%23756%20Visual%20Basic%206.0/README.md) | D | Microsoft Visual Basic 6.0 | Withdrawn by Microsoft; no official download |
| #774 [Witcher Script](../examples/%23774%20Witcher%20Script/README.md) | E | The Witcher 3 script compiler (game or REDkit) | No copy of the game is available for this check |
| #787 [XPages](../examples/%23787%20XPages/README.md) | F | HCL Domino | Commercial; no license or Domino server is available |
| #829 [q](../examples/%23829%20q/README.md) | D | KX kdb+ | The community license bars disclosing test results without KX's written consent |

## Rank A, one step from S (52)

| Entry | Missing |
| --- | --- |
| #008 [AIDL](../examples/%23008%20AIDL/README.md) | picture |
| #013 [API Blueprint](../examples/%23013%20API%20Blueprint/README.md) | picture |
| #015 [ASL](../examples/%23015%20ASL/README.md) | picture |
| #017 [ASP.NET](../examples/%23017%20ASP.NET/README.md) | picture |
| #019 [ActionScript](../examples/%23019%20ActionScript/README.md) | refused broken copy |
| #077 [Brainfuck](../examples/%23077%20Brainfuck/README.md) | picture |
| #094 [CODEOWNERS](../examples/%23094%20CODEOWNERS/README.md) | picture |
| #147 [Cycript](../examples/%23147%20Cycript/README.md) | picture |
| #149 [Cypher](../examples/%23149%20Cypher/README.md) | picture |
| #154 [DIGITAL Command Language](../examples/%23154%20DIGITAL%20Command%20Language/README.md) | public run |
| #167 [DirectX 3D File](../examples/%23167%20DirectX%203D%20File/README.md) | picture |
| #180 [Eagle](../examples/%23180%20Eagle/README.md) | refused broken copy |
| #189 [Eiffel](../examples/%23189%20Eiffel/README.md) | picture |
| #191 [Elm](../examples/%23191%20Elm/README.md) | public run |
| #200 [FIGlet Font](../examples/%23200%20FIGlet%20Font/README.md) | picture |
| #222 [G-code](../examples/%23222%20G-code/README.md) | refused broken copy |
| #230 [GEDCOM](../examples/%23230%20GEDCOM/README.md) | picture |
| #276 [HCL](../examples/%23276%20HCL/README.md) | picture |
| #297 [Hosts File](../examples/%23297%20Hosts%20File/README.md) | picture |
| #314 [Inno Setup](../examples/%23314%20Inno%20Setup/README.md) | public run |
| #326 [JSON5](../examples/%23326%20JSON5/README.md) | picture |
| #388 [Linux Kernel Module](../examples/%23388%20Linux%20Kernel%20Module/README.md) | picture |
| #391 [Literate Agda](../examples/%23391%20Literate%20Agda/README.md) | picture |
| #392 [Literate CoffeeScript](../examples/%23392%20Literate%20CoffeeScript/README.md) | picture |
| #393 [Literate Haskell](../examples/%23393%20Literate%20Haskell/README.md) | picture |
| #418 [Markdown](../examples/%23418%20Markdown/README.md) | picture |
| #441 [Module Management System](../examples/%23441%20Module%20Management%20System/README.md) | public run |
| #452 [Mustache](../examples/%23452%20Mustache/README.md) | picture |
| #460 [NSIS](../examples/%23460%20NSIS/README.md) | public run |
| #488 [Oberon](../examples/%23488%20Oberon/README.md) | refused broken copy |
| #498 [Opal](../examples/%23498%20Opal/README.md) | picture |
| #507 [OpenStep Property List](../examples/%23507%20OpenStep%20Property%20List/README.md) | picture |
| #508 [OpenType Feature File](../examples/%23508%20OpenType%20Feature%20File/README.md) | picture |
| #510 [Org](../examples/%23510%20Org/README.md) | picture |
| #546 [Portugol](../examples/%23546%20Portugol/README.md) | picture |
| #609 [Redirect Rules](../examples/%23609%20Redirect%20Rules/README.md) | picture |
| #613 [RenderScript](../examples/%23613%20RenderScript/README.md) | picture |
| #614 [Rez](../examples/%23614%20Rez/README.md) | picture |
| #616 [Rich Text Format](../examples/%23616%20Rich%20Text%20Format/README.md) | picture |
| #720 [Textile](../examples/%23720%20Textile/README.md) | picture |
| #729 [Type Language](../examples/%23729%20Type%20Language/README.md) | picture |
| #738 [Untyped Plutus Core](../examples/%23738%20Untyped%20Plutus%20Core/README.md) | picture |
| #768 [WebVTT](../examples/%23768%20WebVTT/README.md) | picture |
| #771 [Wikitext](../examples/%23771%20Wikitext/README.md) | picture |
| #772 [Win32 Message File](../examples/%23772%20Win32%20Message%20File/README.md) | picture |
| #779 [X BitMap](../examples/%23779%20X%20BitMap/README.md) | picture |
| #784 [XCompose](../examples/%23784%20XCompose/README.md) | picture |
| #786 [XML Property List](../examples/%23786%20XML%20Property%20List/README.md) | picture |
| #811 [crontab](../examples/%23811%20crontab/README.md) | picture |
| #815 [edn](../examples/%23815%20edn/README.md) | picture |
| #824 [mupad](../examples/%23824%20mupad/README.md) | picture |
| #828 [pkg-config](../examples/%23828%20pkg-config/README.md) | picture |
