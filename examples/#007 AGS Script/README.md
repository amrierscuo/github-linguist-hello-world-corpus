# #007 AGS Script

## Verified on November 19, 2026

The native AGS compiler compiled the room event with an explicit return type. The AGS disassembler confirmed that the event passes the exact greeting to its imported Display call.

Run `agscc -H minimal-display.ash -o room1.o room1.asc && agsdisas room1.o room1.s`.

[Commands, toolchain, output and SHA-256](verification/native_20261119_wave800_main.json).

[Prior attempt](verification/native_20261119_wave800_prior_attempt.json).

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
run the compiled game on Windows: `Compiled/Windows/<nome_gioco>.exe`,
where `<nome_gioco>` is the Game file name of the host project.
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

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.asc` | [room1.asc](room1.asc), [greeting.asc](variants/ext-ash-2e617368/greeting.asc) created; verification pending |
| `.ash` | [hello.ash](variants/ext-ash-2e617368/hello.ash) created; verification pending |

</details>
