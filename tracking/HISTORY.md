# Verification history since 2026-12-17

What changed after only official or reference toolchains started to count. Newest dates are last. Tool versions, outputs and limits are in the [audit of every recorded toolchain](AUDIT_20261218_OFFICIAL_TOOLCHAINS.md); current counts are in the [README](../README.md).

## 2026-12-17: policy change

Only a language's official or reference toolchain counts as verification. Jai, Stata and Clarion syntax were reopened as pending because their only recorded runs used independent, unofficial implementations (Jacket 0.46.1, OpenStat 0.1.0 and Clarion2Java 1.5). Those runs stay in the evidence logs as reference.

## 2026-12-18: audit, second and third pass

An [audit of every recorded toolchain](AUDIT_20261218_OFFICIAL_TOOLCHAINS.md) applied the same rule to 57 more entries: 55 are pending again, and Kusto and Eagle keep syntax checked with Microsoft's Kusto parser and the vendor EAGLE DTD but need behavior from the official tools. PLSQL now points to its Oracle AI Database 26ai Free run.

A second pass the same day ran 23 samples with their official tools: SQL Server LocalDB, reg.exe, NSIS 3.11, Inno Setup 6.7.4, Chez Scheme, OpenRA, Shopify Liquid, Excel Power Query, LTspice, the Minecraft server, Arc 3.2, Adobe ColdFusion (two samples), a SourceMod server, Inferno Fourth Edition, BlackBox Component Builder 1.7.2, Excel's VBA editor, IIS Express with Classic ASP, GNU APL 2.0, mIRC 7.86, TempleOS V5.03 in QEMU and Talon 1.0.0 for syntax and behavior, and, for TMDL, the Tabular Object Model for syntax and Power BI Desktop for behavior.

It reopened 10 more entries: 3 are fully pending and 7 keep syntax but need behavior from the official runtime.

A third pass ran 8 more samples on GitHub-hosted runners with the manual workflow [verify-official.yml](../.github/workflows/verify-official.yml): Docker Engine 28.0.4, the Kusto emulator, MATLAB R2026b, Oracle Pro*C/C++ 23.26.4, IBM Db2 Community Edition 12.1.6.0, smali 2.5.2 with the Android Runtime of Android 14, Redwood EDA SandPiper 1.15 with Verilator and MuPAD 23.2.0 from MATLAB R2023b.

## 2026-12-19

A fourth pass began with free online services from the vendors: Wolfram Language 15.0.1 in Wolfram Cloud and SAS 9.4 M9 in SAS OnDemand for Academics. It also ran ETH Oberon 2.5, Cycling '74 Max 9.2.2 and CodeKit 3.38 on GitHub-hosted runners.

## 2026-12-20

ActionScript ran in the Adobe AIR 51.5.1 runtime and Soong built its sample in a reduced AOSP tree. The same day the Neverwinter Nights: Enhanced Edition server ran NWScript and read 2-Dimensional Array, and Propeller Spin ran on Parallax's own Propeller 1 chip design in simulation. The same pass verified Rez with Apple's Rez from Xcode 16.4, after the sample was changed to declare the `'TEXT'` type itself.

## 2026-12-21

CadSoft EAGLE 7.7.0 opened the Eagle schematic and showed its text, and a free Salesforce Developer Edition org ran the Apex sample. The same day GameMaker LTS 2026 ran the Game Maker Language sample without an account. The Unity Editor 6000.7.1f1 also ran ShaderLab and opened the Unity3D Asset scene, after the scene was corrected to state its format version.

## 2026-12-22

A contributor's run in SoftVelocity Clarion 11.1 verified the Clarion sample; their copy differed only in whitespace, under a new [whitespace rule](../docs/AGENT_GUIDE.md#files-that-differ-only-in-whitespace). The same day the World of Warcraft 12.1.7 client loaded the World of Warcraft Addon Data sample with a free trial account, after its interface number was updated. IBM ILE RPG on the public IBM i 7.5 server PUB400.COM then compiled and ran the RPGLE sample. Linden Lab's own SLua 0.751.0 ran the LSL sample without a Second Life account. Parsers published by NV5 and Progress then checked the syntax of the IDL and OpenEdge ABL samples; neither program was run. An evaluator built from Bohemia Interactive's own Arma: Cold War Assault source ran the SQF sample.

## 2026-12-23

VSI OpenVMS V9.2-3, from the vendor's free Community License Package, ran the DIGITAL Command Language and Module Management System samples.

## 2026-12-24

The counts did not change. Thirty-two verified samples ran again with the original program of their language or format, because the recorded check had used an independent one: Neo4j for Cypher, Marlin for G-code, MediaWiki for Wikitext, X.Org's own tools for its image, font and key files, and others. The [eighteenth pass](AUDIT_20261218_OFFICIAL_TOOLCHAINS.md#eighteenth-pass-original-programs-2026-12-24) lists them all, with the 15 entries that keep an independent program and the reason for each. The CODEOWNERS and Type Language samples were corrected, and the text in the CWeb sample is now in English.

Fourteen evidence images were taken out of the example pages, because the published rules of the programs' makers do not clearly allow them: two of World of Warcraft Addon Data and one each for Apex, Game Maker Language, Inno Setup, Kit, LTspice Symbol, Max, NSIS, RPGLE, SAS, ShaderLab, Unity3D Asset and Wolfram Language. The evidence files keep the results as text and the hash of each image. The ActionScript, Component Pascal and Talon images now show only the part with the output. The [Glyph notes](../docs/evidence/glyph-pointwise/README.md) describe the failed start in words, because Cadence's terms also ask for permission first.

The [Linguist Dex](https://amrierscuo.github.io/github-linguist-hello-world-corpus/#screenshots) has a Screenshots view with 66 images of samples that show something in a window, a page or an image of their own. Fifty-four of them are new: the unchanged samples ran on GitHub-hosted Linux runners in the program of their language or format, and the [scripts](../tools/screenshots/) are published. The image for VBScript shows a message box of `wscript.exe` on Windows 11. These runs do not replace the recorded verifications.

## 2026-12-25

The counts did not change. The [Linguist Dex](https://amrierscuo.github.io/github-linguist-hello-world-corpus/) has a new design: a stamp album with its text in Times New Roman. Each language is a stamp in its GitHub color, with its main file extension and a pattern drawn from its Linguist ID. The names, numbers, colors, logos and screenshots are the same as before. Devices without Times New Roman load Tinos, and the [attribution page](../site/attributions.html#fonts) lists the sources of the font and of the textures.

The source files and check scripts of the main samples no longer have Italian text. A comment in the AIDL sample, two names in the API Blueprint sample, one sentence each in the Literate Agda, Literate CoffeeScript and Literate Haskell samples, and the messages of the ASL and ASP.NET check scripts are now in English. The code of the samples is the same. All seven ran again on GitHub-hosted runners with the original program of their language or format, and the [scripts](../tools/official/) are published. The ASL check script had an old fault: with a broken file, it stopped before its own error message. It is corrected. Twelve Italian placeholders in the commands of other example pages and of the trackers are in English too. Some evidence files of past runs and three variant files still have Italian text.

A review of the recorded evidence then found four samples that their own programs refuse: CartoCSS, Opal, QuakeC and ZenScript. The former checks had not noticed, and for Opal and ZenScript the check itself had added the function that the sample called. All four are corrected and ran with the original programs: carto with Mapnik, Opal, id Software's Quake and CraftTweaker. The [nineteenth pass](AUDIT_20261218_OFFICIAL_TOOLCHAINS.md#nineteenth-pass-corrected-samples-2026-12-25) gives the details. The same review found 16 more entries whose recorded check is incomplete; they have not run again yet. The Screenshots view of the Dex now has 68 images, with the new ones for CartoCSS and QuakeC.

On 2026-12-27, eleven of those 16 entries ran again with the real programs, and eight passed: AGS Script in the game engine, BlitzBasic in its window, Cycript on a Mac, Filterscript and RenderScript on Android, the Linux kernel module in a running kernel, Oz in its Browser and the Netlify rule in Netlify's own server. The Oz and BlitzBasic samples were corrected. The other eight entries keep an incomplete check: three did not pass and five need a paid game or a license. The [twentieth pass](AUDIT_20261218_OFFICIAL_TOOLCHAINS.md#twentieth-pass-the-entries-with-an-incomplete-check-2026-12-27) gives the details. The Screenshots view of the Dex now has 71 images, with new ones for AGS Script, BlitzBasic and Filterscript.

On 2027-01-02, every main sample received a [rank](../docs/RANKS.md) from S to F that says how strong its recorded check is. The ranks replace the short list of incomplete checks in the twentieth pass, which did not use the same measure for every entry. No sample ran again, and the counts of verified samples did not change. The status field of Elixir and Erlang, which still said blocked although both were verified, was corrected. The same day the ranks were added to the Dex, with a letter on every stamp and a filter.

Later that day the rank became the only public measure. Until then 27 samples were called pending because their original program had not run them, although a valid check by another program existed for 22 of them. They now show that check through their rank, and only the five samples at F have none. The flags of the tracker did not change. The Dex now lists all 836 entries with the numbers of the corpus, in two categories: 578 names that GitHub counts and 258 entries that it does not count under their own name. All 836 samples exist, so the Dex carries a seal and the README a picture that say 100%.

## Reference runs and earlier checkpoints

NetLinx behavior still needs a controller. See the [Jai reference run](VERIFICATION_20261215_JAI.md), the [Stata reference run](VERIFICATION_20261215_STATA_OPENSTAT.md), the [Clarion reference run](VERIFICATION_20261215_CLARION.md), the [NetLinx check](VERIFICATION_20261213_NETLINX.md), and the [546-example checkpoint](VERIFICATION_20261105_TARGET546.md).
