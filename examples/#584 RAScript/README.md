# #584 RAScript

## Verified on December 12, 2026

The official RATools 1.17.4 command-line compiler processed the original hello.rascript with exit code 0. It wrote the Rich Presence file 0-Rich.txt containing Display: followed by Hello, World!. A copy with a missing closing parenthesis was rejected with exit code 2.

Run `rascript-cli -v -i hello.rascript -o out`.

[Commands, toolchain, output and SHA-256](verification/native_20261212_net_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Fill RAScript in a presence that displays greeting.

Canonical type `programming`, language_id `601118790`.

Suggested toolchain: RATools RAScript interpreter/compiler.

From the example directory:

```sh
Aprire hello.rascript in RATools e compilare il Rich Presence output.
```

Expected result: Rich Presence output with Display: and Hello, World!.

Rich presence is a state string of a game: it is not published or sent to RetroAchievements.

Stato iniziale: creato; sintassi e semantica in attesa. RATools compiler non configurato.

Sources:

- [RATools](https://github.com/Jamiras/RATools)
- [RAScript](https://docs.retroachievements.org/developer-docs/ratools.html)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.rascript` | [hello.rascript](hello.rascript) Syntax and behavior verified

</details>
