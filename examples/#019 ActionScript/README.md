# #019 ActionScript

## Verified on December 20, 2026 with Adobe AIR 51.5.1

The official Adobe AIR SDK 51.5.1.3 compiled the unchanged `HelloWorld.as` with no errors. Run in the AIR runtime, it showed `Hello World` on the stage. [Evidence](verification/native_20261220_adobe_air.json), [screenshot of the stage](verification/native_20261220_adobe_air_stage.png) and [public run](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/50608828869).

## Earlier run on November 18, 2026 (Apache Flex for syntax; Ruffle for behavior, unofficial, superseded)

Apache Flex compiled the original ActionScript 3 class. The compatible AVM rendered its original TextField in a private framebuffer at runtime and the captured stage displayed the exact Hello World text.

Run `mxmlc -output=hello.swf HelloWorld.as; xvfb-run -a ruffle hello.swf; OCR the stage`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_wave736_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

`HelloWorld.as` is an **ActionScript 3** document class derived from `Sprite`.
The constructor creates a `TextField`, assigns `Hello World` and adds it to the
display list. The greeting appears on the stage, not in the console.

Required toolchain: `mxmlc` compiler (Apache Flex SDK with the appropriate
`playerglobal.swc` library) and a SWF compatible runtime. From the directory
of the example, with the compiler configured in the PATH, this command compiles
and checks the ActionScript syntax:

```sh
mxmlc -strict=true -output=HelloWorld.swf HelloWorld.as
```

Expected result of the syntax check: exit code zero and creation
of `HelloWorld.swf` without errors. This command is recorded as both the build
and the verification command entry; it does not verify the rendering by itself.

To check the behavior you need to open the generated file in a SWF runtime
compatible with ActionScript 3 and observe the `Hello World` text on the stage.
With the AIR SDK, `adl` runs the SWF from an application descriptor.

Syntax and behavior verified: **yes**.

Primary references: [Flex compilers, Apache](https://flex.apache.org/doc/flex/using/flx_mxml_mx.html)
and [TextField, Adobe](https://help.adobe.com/en_US/FlashPlatform/reference/actionscript/3/flash/text/TextField.html).

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.as` | [HelloWorld.as](HelloWorld.as) Syntax and behavior verified |

</details>
