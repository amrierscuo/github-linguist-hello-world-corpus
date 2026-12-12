# #750 Verse

## Verified on December 12, 2026

Unreal Editor for Fortnite 44.00 compiled the original hello.verse in a Blank island project with the result SUCCESS. The hello_world_device was placed on the island and a private edit session was launched in the Fortnite client. When the game started, OnBegin ran and the session log recorded the exact line Hello, World! once, between the WaitingForCameras and Warmup states. A copy with a missing closing parenthesis was rejected with vErr:S80.

Run: UEFN: copy hello.verse into a Blank island project, Compile Verse, place hello_world_device, Launch Session, read the Output Log.

[Commands, toolchain, log excerpt and SHA-256](verification/native_20261212_uefn_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

The device's `OnBegin` callback calls `Print("Hello, World!")`. The canonical Linguist type is `programming` and its `language_id` is `180832205`.

## Recorded syntax check

The Epic Verse grammar from Unreal Engine 5.8.3 accepted all 232 bytes of [hello.verse](hello.verse). A copy with a missing closing parenthesis produced `S80`. The [evidence record](verification/documentary_20261203.json) includes the commands, exit codes, and source SHA-256.

## Documentary closure

- Epic's tutorial records `Hello, world!` in the Fortnite Log tab after the sample device starts. Its device uses the same imports, `creative_device` base, `OnBegin` override, and string `Print` call. The tutorial uses a lowercase `w` and also prints the result of an arithmetic expression. [Epic's published playtest](<https://dev.epicgames.com/documentation/en-us/fortnite/modify-and-run-your-first-verse-program-in-unreal-editor-for-fortnite>)
- A developer reported `Hello World` in the UEFN Output Log after launching and starting a session with a similar callback. Their example repeated the print and their report also describes a separate logging regression after rebuilding. [Developer's playtest report](<https://forums.unrealengine.com/t/cant-see-print-function-in-verse-with-output-log-or-message-log/2395427>)

Epic's string `Print` API writes the supplied message to the log. The corpus device passes `Hello, World!` once, with an uppercase `W`. That exact line is the expected result in a compatible private playtest. This documented result is an inference. A UEFN build and Fortnite run of this corpus file remain unverified. [Verse Print API](<https://dev.epicgames.com/documentation/fortnite/verse-api/versedotorg/verse/print>)

## Reproduce in a private playtest

Build Verse Code in UEFN, place the device on a test island, start a private session, and inspect the Fortnite Log tab. The device should print Hello, World! when the session starts and OnBegin runs.

| Extension | Recorded status |
| --- | --- |
| `.verse` | [hello.verse](hello.verse) Syntax and behavior verified

</details>
