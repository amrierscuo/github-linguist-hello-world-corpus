# #003 4D

## Verified on November 19, 2026

Official tool4d executed the finalized 4D method in headless mode. The documented LOG EVENT output channel emitted the exact greeting on standard output.

Run `tool4d --project Project/Hello.4DProject --dataless --skip-onstartup --startup-method RunGreeting`.

[Commands, toolchain, output and SHA-256](verification/native_20261119_wave800_main.json).

[Prior attempt](verification/native_20261119_wave800_prior_attempt.json).

<details>
<summary>Earlier instructions and evidence</summary>

`HelloWorld.4dm` is the source of a 4D project method. The method calls
`ALERT` and displays `Hello, World!` in a window with an OK button.

## Toolchain and commands

We need the **4D** application in development mode. Create an empty project,
create the `HelloWorld` project method and insert the file content.
The only `.4dm` is a source unit: this folder does not contain a complete 4D
project or a binary database.

Actual check command in the IDE: `Design > Compiler... > Check Syntax`.
Optional compilation, if licensed:
`Design > Compiler... > Compile`. To verify the behavior, run the method
`HelloWorld` via the Explorer or the method execution command.

Expected result: no error from the syntax check and a window with the
exact text `Hello, World!`. To integrate the file on disk into an existing
project, the location of the methods is `Project/Sources/Methods/`.

## Status and limitations

Artifact created; syntax and behavior **not yet verified**. The 4D
application is not available in this session. Filling instructions depend
on the host project and, for native compilation, the license.

## Official sources

- [4D, `ALERT` command](https://developer.4d.com/docs/commands/alert).
- [4D, project architecture and `.4dm` methods](https://developer.4d.com/docs/Project/architecture).
- [4D, compilation and `Check Syntax`](https://developer.4d.com/docs/Project/compiler).

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.4dm` | [HelloWorld.4dm](HelloWorld.4dm) Syntax and behavior verified |

</details>
