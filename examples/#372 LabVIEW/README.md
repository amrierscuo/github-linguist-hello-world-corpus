# #372 LabVIEW

## Verified on December 12, 2026

Hello.vi was created in LabVIEW 2026 Q3 Community Edition: a Hello, World! string constant wired to a string indicator named String. Through LabVIEW's ActiveX server the indicator was cleared, the VI was run, and the indicator then held exactly Hello, World!; a temporary in-memory edit to Hello World made the same check fail. Hello.lvproj and Hello.lvlib were opened and saved by LabVIEW after their relative URLs were corrected to ../, and the project loads with no warnings with Hello.vi owned by Hello.lvlib. LabVIEW could not save the original class template (memory or data structure corrupt), so Hello.lvclass was recreated in LabVIEW as an empty class that inherits from LabVIEW Object; it has no methods, so it has no behavior to verify.

[Hello.vi](Hello.vi) is the graphical program; [Hello.lvproj](Hello.lvproj), [Hello.lvlib](Hello.lvlib) and [Hello.lvclass](Hello.lvclass) were saved by LabVIEW 2026 Q3.

Run: Open Hello.lvproj in LabVIEW 2026 Q3 and run Hello.vi from Hello.lvlib; or via ActiveX: GetVIReference(Hello.vi), SetControlValue('String',''), Run, GetControlValue('String').

[Checks, toolchain and SHA-256](verification/native_20261212_labview_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

The example includes three **XML container templates** with the canonical extensions `.lvproj`, `.lvlib`, and `.lvclass`. The root elements `Project`, `Library`, and `LVClass`, and the LVVersion field, follow NI's public examples. These templates need to be completed and saved in LabVIEW; they are not executable graphical VIs.

`Hello.vi` is a dependency that **still needs to be created**. No placeholder VI file is included. The project and library references therefore remain intentionally unresolved. The `.lvclass` contains no private data or methods and needs to be completed in the native editor.

## User-requested procedure

1. Open or recreate the project in LabVIEW and create `Hello.vi` in the same folder.
2. Add a string indicator to the Front Panel.
3. Add a `Hello, World!` string constant to the Block Diagram and wire it to the indicator.
4. Save the VI and the containers in the IDE, then run the VI and check the greeting.
5. If the VI belongs to the library, confirm that the project includes it through the library, then save the resolved references.

The container files were created as templates. **LabVIEW syntax and semantics remain unverified.** Reading the XML alone does not count as LabVIEW verification.

Sources: user-provided material and NI container structures at https://github.com/ni/labview-memory-management-tools ; https://www.ni.com/en/support/documentation/supplemental/07/labview-project-file-format.html

## Extension coverage

Checks for the main example and its variants are recorded separately.

| Extension | File / status |
| --- | --- |
| `.lvproj` | [Hello.lvproj](Hello.lvproj) Syntax and behavior verified
| `.lvclass` | [Hello.lvclass](Hello.lvclass) Syntax verified; empty class, no behavior to verify
| `.lvlib` | [Hello.lvlib](Hello.lvlib) Syntax and behavior verified

</details>
