# Current corpus status

| Coverage | Status |
| --- | ---: |
| Canonical entries with artifacts or drafts | 836 / 836 |
| Entries with syntax verified for the main sample | 813 / 836 |
| Entries with semantics verified for the main sample | 809 / 836 |
| Language and extension pairs with files | 1749 / 1749 |
| Distinct extensions with primary artifacts | 1489 / 1489 |
| Pairs still missing an artifact | 0 |

The 836 entries cover programming languages, data, markup and prose. The 1,749 language and extension pairs count shared suffixes separately.
Extensions are not 836 additional languages, and verifying a language sample does not verify all its variants.
Only a language's official or reference toolchain counts as verification. The [toolchain audit of 2026-12-18](AUDIT_20261218_OFFICIAL_TOOLCHAINS.md) reopened 57 entries whose only recorded run used an unofficial implementation. A second pass the same day verified 23 samples with their official tools and reopened 10 more. A third pass, run with GitHub Actions, verified 8 more. A fourth pass, on 2026-12-19, uses vendors' free online services and trial desktop tools and has verified 5 so far. A fifth pass, on 2026-12-20, checked the behavior of ActionScript in the Adobe AIR runtime and of Soong in a reduced AOSP tree. A sixth pass the same day verified 2-Dimensional Array and NWScript in the Neverwinter Nights server, Propeller Spin on Parallax's own chip design, simulated, and Rez with Apple's Rez from Xcode. A seventh pass, on 2026-12-21, verified the behavior of Eagle in CadSoft EAGLE 7.7.0. An eighth pass the same day verified Apex in a free Salesforce Developer Edition org. A ninth pass the same day verified Game Maker Language in GameMaker LTS 2026. A tenth pass the same day verified ShaderLab and Unity3D Asset in the Unity Editor. An eleventh pass, on 2026-12-22, verified Clarion from a contributor's run in SoftVelocity Clarion 11.1. A twelfth pass the same day verified World of Warcraft Addon Data in the World of Warcraft client. A thirteenth pass the same day verified RPGLE with IBM ILE RPG on a public IBM i server. A fourteenth pass the same day verified LSL with SLua, the compiler and runtime published by Linden Lab. A fifteenth pass the same day verified only the syntax of IDL and OpenEdge ABL, with parsers published by NV5 and Progress. A sixteenth pass the same day verified SQF with the evaluator in Bohemia Interactive's published engine source. A seventeenth pass, on 2026-12-23, ran the DIGITAL Command Language and Module Management System samples on VSI OpenVMS V9.2-3. An eighteenth pass, on 2026-12-24, ran 32 verified samples again with the original program of their language or format, in place of an independent one. The counts did not change, and 15 entries keep an independent program under a written rule.

[Verse](../examples/%23750%20Verse/README.md) was previously closed by documentary evidence and now has a direct UEFN and Fortnite run. The [progress tracker](progress.json) records the current resolved total.

## Four cases with preliminary artifacts

- MiniD and Charity: the snippets supplied by the user are preserved as drafts. Their grammar and runtime have not been validated. Charity is not marked as a working program.
- JetBrains MPS: an adapted official JetBrains sample with a model, language and solution. MPS generation and execution are pending. The Apache-2.0 license is preserved.
- Altium Designer: altiumts0.0.89 accepted four original ASCII files in a round trip with content assertions. Importing and reopening them in Altium and generating Gerber output remain pending.

Three extension pairs use a third-party file instead of an original example:

- Visual Basic 6.0 [`.Dsr`](../examples/%23756%20Visual%20Basic%206.0/variants/dsr-56141c9c/README.md) is a genuine Add-In designer from Apache OpenOffice, kept byte-identical under Apache-2.0, because no original `.Dsr` can be produced without the VB6 IDE. Its loading in VB6 is pending.
- REALbasic [`.rbres`](../examples/%23587%20REALbasic/variants/rbres-d3a6499f/README.md) and [`.rbuistate`](../examples/%23587%20REALbasic/variants/rbuistate-7b025da0/README.md) come from the ParseSocket project by Derk Jochems under MIT, because Real Studio needs a license that is no longer sold. Loading them in Real Studio is pending.

Wolfram Language [`.nbp`](../examples/%23775%20Wolfram%20Language/variants/nbp-033a34e8/README.md) used a third-party Player notebook until 2026-12-17. It is now a minimal, unsigned Hello World notebook, because a signed Player notebook can no longer be produced; its checks are pending.

## Browse the records

- [All extensions and artifacts](EXTENSIONS.md).
- [Extensions still missing an artifact](EXTENSIONS_PENDING.md).
- [Entry catalog](CATALOG.md), [language tracker](languages_tracker.json), [extension tracker](extensions_tracker.json).
- [Language counts](progress.json), [extension counts](extensions_progress.json), [additional checks](RECHECKS.md).

New aliases are byte-identical copies of the corresponding sources. Other variants have content appropriate to their role: header, module, configuration, descriptor or data.
Formats that require native generation retain a documented blocker instead of an empty file or fabricated binary.
Verification flags stay false until a real parser, compiler or consumer passes a recorded check.

The READMEs list the commands. Toolchains, build outputs and caches stay outside the corpus. Logs preserve actual outputs, exit codes, timestamps and hashes; local path prefixes are normalized where noted. Jai #330 and Stata #683 are pending: their only recorded runs used unofficial implementations (Jacket 0.46.1 and OpenStat 0.1.0), which since 2026-12-17 are kept as reference evidence and not counted.
Text-mode capture may normalize CRLF to LF. Changes to verified sources require a new check.

The original YAML reference retains SHA-256 `183243e30496ba53f5f8743b0e39c9f0e0bccc5a32639f7b541cc2285db0e043`.

Earlier ZIP files and BATCH reports are historical checkpoints. This page and the trackers describe the current corpus.
