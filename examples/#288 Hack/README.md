# #288 Hack

## Verified on November 18, 2026

The official HHVM executable from its public image evaluated the unchanged Hack source. The isolated root filesystem ran its entry point and printed the exact greeting.

Run `hhvm -m cli hello.hack in the digest-pinned publisher image`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_wave736_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Voice and canonical order of the `reference/languages.yml` of the corpus.Sources and fixtures are original.

## Goal

Run the Hack entry point and print Hello, World!.

The Hack source declares <<__EntryPoint>> and main():void, with concatenation and echo. The <?hh tag is not required in modern .hack files. PHP does not verify this entry point or the Hack type system.

## Toolchain and reproduction

HHVM/Hack and hh_client typechecker; actual versions to be recorded

Commands in the example folder with the tools available in PATH. Use a temporary copy for build and output; test dependencies are isolated in work.

```text
Con progetto Hack appropriato: hh_client
```

```text
hhvm hello.hack
```

## Expected result and status

stdout Hello, World! followed by newline.

Artifact created: yes. syntax verified: no. behavior verified: no.

Documented source; no native parser/compilatore/runtime performed for this item.

Commitments: HHVM/Hack and typechecker not available; verification pending.

## Primary sources

- https://docs.hhvm.com/hack/source-code-fundamentals/program-structure/
- https://hacklang.org/

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.hack` | [hello.hack](hello.hack), [driver.hack](variants/hhi-b673df30/driver.hack) created; verification pending |
| `.hh` | [hello.hh](variants/hh-bc9ff2ca/hello.hh) created; verification pending |
| `.hhi` | [hello.hhi](variants/hhi-b673df30/hello.hhi) created; verification pending |
| `.php` | [hello.php](variants/php-7410d4a4/hello.php) created; verification pending |

</details>
