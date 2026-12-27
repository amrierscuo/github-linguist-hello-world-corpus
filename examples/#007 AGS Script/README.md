# #007 AGS Script

## Verification status

Syntax and behavior: **verified** on December 27, 2026 with the editor and engine of Adventure Game Studio 3.6.3.17.

## Official run on December 27, 2026

Adventure Game Studio's own editor compiled a game made of its Sierra-style template and the unchanged room script. The engine then played it, and the message box with Hello, World! appeared after the fade-in, as the picture shows. The editor wrote:

```text
$ AGSEditor.exe /compile Game.agf
$ Sierra-style.exe --windowed --gfxdriver software
AGS: The game compiled successfully
hello, exit code of the editor: 0
```

The editor refused a copy without a semicolon: Error (line 3): Expected ';' at line 3 in room1.asc. The run was on a GitHub-hosted Windows Server 2025 runner. Complete record: [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/52119836674/job/161161894593), [check script](../../tools/official/windows.ps1) and [commands, output and SHA-256](verification/native_20261227_official.json).

Limits:

- The greeting was read by eye in the picture: the engine writes it only on the screen.
- A room script runs only when the room's event table names its function. The editor's Events panel writes that link into the room file; here `tools/official/agsroom.py` writes the same link.
- The template's pictures have no license. For the picture, the check adds a few lines to the template's global script that make the room black and hide its panels. They do not touch the room script.

![A black game screen with Hello, World! in a white message box](verification/native_20261227_official.png)

Game screen of the Adventure Game Studio engine 3.6.3.17, without the window frame. The room is black on purpose, and the message box shows the greeting of the sample.

Adventure Game Studio, © 1999-2011 Chris Jones and 2011-2026 various contributors, Artistic License 2.0. The image is excluded from the project's MIT License.

## Earlier run on November 19, 2026

The compiler of AGS alone compiled the room script, and a disassembler showed the call of Display. No game ran. [Evidence](verification/native_20261119_wave800_main.json), [prior attempt](verification/native_20261119_wave800_prior_attempt.json).

<details>
<summary>Earlier instructions and evidence</summary>

`room1.asc` is a room script for **Adventure Game Studio (AGS)**.
The `room_AfterFadeIn` handler shows `Hello, World!` in the message window after
the player enters the room. The call is blocking until the player closes the
message.

## Toolchain and commands

It requires **AGS Editor 3.6.x** and its game engine. Create a project from
a template with an initial room and a configured character. Open the
script of the initial room and insert the content of `room1.asc`.

In the Events properties of the room connect `Enters room after fade-in` to the
`room_AfterFadeIn` function. The function name alone does not establish the
link for a room event. If the template already has the handler,
add the `Display` call without defining two functions.

Actual compilation command: `Build > Build EXE` in the AGS Editor. Command to
run the compiled game on Windows: `Compiled/Windows/<game_name>.exe`,
where `<game_name>` is the Game file name of the host project.
A window with `Hello, World!` appears on entering the room, after the fade-in.

The `.asc` file is the source unit of the example; this folder does not contain
a complete AGS project, pictures, a binary room or a compiled game.

## Status and limitations

Artifact created; syntax and behavior **not yet verified** by the compiler
and by the AGS engine. Editor, host project and resources are not available in this
session.

## Official sources

- [AGS, `Display` function](https://adventuregamestudio.github.io/ags-manual/Globalfunctions_Message.html).
- [AGS, room events and `room_AfterFadeIn`](https://adventuregamestudio.github.io/ags-manual/EventTypes.html).
- [AGS, distribution and `Build EXE`](https://adventuregamestudio.github.io/ags-manual/DistGame.html).

</details>

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.asc` | [room1.asc](room1.asc), [greeting.asc](variants/ext-ash-2e617368/greeting.asc) created; verification pending |
| `.ash` | [hello.ash](variants/ext-ash-2e617368/hello.ash) created; verification pending |
