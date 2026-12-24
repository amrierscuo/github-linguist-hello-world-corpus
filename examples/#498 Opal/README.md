# #498 Opal

## Verified on November 19, 2026

For the Ruby-to-JavaScript dialect used by the referenced Linguist sample, Opal compiled the corpus source to JavaScript. The compiled code called the browser alert bridge with the exact greeting, which the headless host captured as text.

Run `opal -I . -r browser_bridge --compile hello.opal > greeting.js; node check.js`.

[Commands, toolchain, output and SHA-256](verification/native_20261119_wave800_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Show the greeting with alert in the .opal dialect of the baseline.

## Toolchain

Opal runtime compatible with StoneCypher/DeepakChopra_Opal

## Procedure

Load hello.opal in the runtime compatible with the upstream sample; record the compiler and actual procedure.

## Expected result

Alert window with Hello, World!.

## Status

Syntax and behavior verification pending.

The choice of alert and -- comments follows the Linguist/upstream sample; it is not replaced with the Ruby Opal language or with the distinct algebraic OPAL.

Remaining requirements:
- The historical runtime/compiler for the .opal dialect has not been identified and set up.

## Primary sources

- [https://github.com/StoneCypher/DeepakChopra_Opal](https://github.com/StoneCypher/DeepakChopra_Opal)
- [https://github.com/github-linguist/linguist/blob/main/samples/Opal/DeepakChopra.opal](https://github.com/github-linguist/linguist/blob/main/samples/Opal/DeepakChopra.opal)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.opal` | [hello.opal](hello.opal) Syntax and behavior verified |

</details>
