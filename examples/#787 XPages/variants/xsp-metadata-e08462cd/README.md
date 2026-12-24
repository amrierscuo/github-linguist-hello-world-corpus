# 0787: XPages: `.xsp.metadata`

## Latest recorded verification

**Syntax verified** for `.xsp.metadata`; behavior does not apply. Greeting.xsp.metadata is the Domino Designer sidecar note for the main sample Greeting.xsp, written in DXL like the Linguist sample navbar.xsp.metadata: a note of class form with the $Flags value used for XPage design notes, $TITLE and $FileNames naming Greeting.xsp. It leaves out the replica ID, UNID, timestamps and signer that only Designer can assign. The .NET XmlReader validated it against HCL's official domino_9_0_1.dtd: valid, and the Linguist sample is valid too; a copy with class="xpage" and a copy with an undeclared child element were rejected. This checks syntax only: the file holds design metadata and has no behavior to run. [Recorded evidence](../../verification/native_20261213_dxl_dtd_xsp_metadata.json).

File: [Greeting.xsp.metadata](Greeting.xsp.metadata). Sources: [HCL domino_9_0_1.dtd](https://github.com/HCL-TECH-SOFTWARE/domino-jnx/blob/main/test/it-domino-jnx/src/test/resources/dxl/xmlschemas/domino_9_0_1.dtd) and [Linguist sample](https://github.com/github-linguist/linguist/blob/main/samples/XPages/navbar.xsp.metadata).

<details>
<summary>Earlier status</summary>

.xsp.metadata canon suffix of the XPages language.

Provenience: original example written for the role of this suffix.

Control provided, from the folder of the variant:

```text
No command executed; the generator/importer described in the sources is needed.
```

Expected result: a genuine artifact exported/generated from its original tool.

Status: blocked; no simulated artifact; syntax and behavior not verified.

Designer XPages metadata with unidentified proprietary schema/version: a reliable structure is missing for this compound suffix and the .xsp. control is not renamed

Primary sources:

- [https://help.hcl-software.com/dom_designer/10.0.1/basic/H_CUSTOM_CONTROLS_IN_ECLIPSE.html](https://help.hcl-software.com/dom_designer/10.0.1/basic/H_CUSTOM_CONTROLS_IN_ECLIPSE.html)

</details>
