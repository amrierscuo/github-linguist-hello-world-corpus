# #787 XPages

## Verification status

Syntax and behavior: **pending**. HCL Domino, the official toolchain, has not run this sample. Since 2026-12-17 the corpus counts only a language's official or reference toolchain as verification. The Mojarra JSF 2.2.20 with an XPages tag mapping run recorded below used an independent, unofficial implementation, so it is kept as reference evidence and is not counted (reopened on 2026-12-18).

## Reference run on November 19, 2026 (unofficial, not counted)

The harness resolved the original custom control from its XPages configuration. The real JSF Facelets renderer loaded the unchanged view and returned the greeting in the component’s HTML using the recorded XPages tag mapping.

Run `java -cp <JSF and Tomcat dependencies> XPagesTest.java`.

[Commands, toolchain, output and SHA-256](verification/native_20261119_wave800_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry and order from reference/languages.yml. The source and fixtures are original.

## Goal

Upload a custom XPages control configured to show Hello, World!.

L’artefatto canonico .xsp-config registra il controllo, namespace, tag e file composito. La fixture .xsp contiene il valore da renderizzare. Non si attribuisce una verifica XPages alla sola buona formazione XML.

## Toolchain and reproduction

HCL Domino Designer/XPages, versione da registrare

Commands from the example folder; use tools installed in PATH and a temporary copy for build/output. The test dependencies are isolated in work.

```text
Domino Designer: importare Greeting.xsp-config e Greeting.xsp nella cartella CustomControls, compilare e inserire il controllo Greeting in una pagina di prova
```

## Expected result and status

Controllo Greeting renderizzato con Hello, World!.

Artifact created: yes. syntax verified: no. behavior verified: no.

Documented source; no original parser/compiler/runtime performed for this item.

Commitments: Domino Designer/XPages unavailable; component parser and hanging renderings.

## Primary sources

- https://help.hcl-software.com/dom_designer/10.0.1/basic/H_CUSTOM_CONTROLS_IN_ECLIPSE.html

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.xsp-config` | [Greeting.xsp-config](Greeting.xsp-config) created; verification pending (unofficial reference run only) |
| `.xsp.metadata` | [Greeting.xsp.metadata](variants/xsp-metadata-e08462cd/Greeting.xsp.metadata) Syntax verified against the DXL DTD; no behavior to run |

</details>
