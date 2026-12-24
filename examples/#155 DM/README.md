# #155 DM

## Verified on November 18, 2026

The official Linux compiler built the exact DM inputs. Its runtime executed the world’s initialization in an isolated headless namespace and recorded the greeting.

Run `DreamMaker <original project>; DreamDaemon <compiled world> -invisible -close`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_wave736_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

The canonical entry and order come from the corpus's `reference/languages.yml`. Sources and fixtures are original; any dumps or bundles come from the stated tools.

## Goal

Compile a BYOND DM world that writes Hello, World! to the server log and shuts down.

hello.dm redefines /world/New(), calls ..() and uses the world's output. hello.dme includes the source for DreamMaker. The goal is a short local server startup, without maps, clients or graphic resources.

## Toolchain and reproduction

BYOND DreamMaker and DreamDaemon; actual versions to be recorded

Commands in the example folder with the toolchain available in PATH. Use a temporary copy: databases, objects, audio and other test outputs do not belong in the corpus.

```text
DreamMaker hello.dme
```

```text
DreamDaemon hello.dmb -trusted -close
```

## Expected result and status

world.log shows Hello, World! during /world/New(); shutdown() terminates the world.

Artifact created: yes. syntax verified: no. behavior verified: no.

The source is documented; no native parser/compiler/runtime has been run for this item.

Blockers: BYOND toolchain not set up; DM compilation and DreamDaemon runtime remain to be run.

## Primary sources

- https://www.byond.com/docs/guide/chap08.html
- https://www.byond.com/docs/ref/contents.html

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.dm` | [hello.dm](hello.dm) Syntax and behavior verified |

</details>
