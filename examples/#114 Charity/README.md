# #114 Charity

## Verified on November 19, 2026

The original interpreter evaluated the corrected Charity expression. Its resulting character list is displayed as the exact greeting.

Run `Run the original i386 binary from its PRELUDE directory and supply hello.ch on standard input`.

[Commands, toolchain, output and SHA-256](verification/native_20261119_wave800_main.json).

[Prior attempt](verification/native_20261119_wave800_prior_attempt.json).

<details>
<summary>Earlier instructions and evidence</summary>

`hello.ch` retains the draft proposed by the user. **It is not a validated Charity example**: the `def hello : unit` statement and the primitive `putStrLn` remain to be confirmed with the original manual and the original Charity interpreter.

Textual artifact created as a draft; syntax and behavior not verified. The presence of the `.ch` extension does not show that the program is accepted by the language.

Procedure: obtain a compatible Charity interpreter, adapt the definition to its actual grammar, and check whether the output operation works. The desired result is `Hello, World!`.

## Provenance

- Snippet provided by the user in this chat.
- Reference sample Linguist: https://github.com/github-linguist/linguist/blob/main/samples/Charity/example.ch
- Author's Academic Site: https://cspages.ucalgary.ca/~robin/

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.ch` | [hello.ch](hello.ch) Syntax and behavior verified |

</details>
