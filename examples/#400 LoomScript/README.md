# #400 LoomScript

## Verified on November 22, 2026

The pinned LoomScript compiler built Main.loom from the unchanged HelloWorld.ls and the recorded project fixture. The native LoomPlayer ran the resulting assembly in an isolated Xvfb display. HelloWorld.run printed the exact line `Hello, World!`. The application loop was stopped after eight seconds by the test timeout, which returned 124. The log also records unavailable audio and failed connection attempts to the optional localhost asset server.

Run `cd "$LOOM_PROJECT" && mkdir -p bin && "$LOOM_LSC" --root "$LOOM_SDK/" --project "$LOOM_PROJECT" HelloWorld.build && SDL_VIDEODRIVER=x11 SDL_AUDIODRIVER=dummy LIBGL_ALWAYS_SOFTWARE=1 xvfb-run -a -s '-screen 0 640x480x24 -nolisten tcp' timeout --kill-after=3s 8s stdbuf -oL -eL "$LOOM_PLAYER" "$LOOM_PROJECT/bin/Main.loom"`.

[Commands, toolchain, output and SHA-256](verification/native_20261122_wave800_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Launch an original LoomScript application and render the greeting from run.

## Toolchain

Historical LoomSDK; version to be recorded

## Commands and procedure

Insert HelloWorld.ls as the main class of the Loom project; loom build; loom run

## Expected result

run invokes base initialization and trace emits Hello, World!.

## Status

Syntax and behavior verification pending.

It is the LoomScript language of the Loom Native SDK for applications/games. The class extends loom.Application and keeps super.run as indicated by the vendor code. It is not the blockchain SDK of the same name.

Remaining requirements:
- Historical Loom compiler/runtime not set up; application build/startup pending.

## Primary sources

- [https://github.com/LoomSDK/LoomSDK](https://github.com/LoomSDK/LoomSDK)
- [https://github.com/LoomSDK/LoomSDK/blob/master/sdk/src/loom/Application.ls](https://github.com/LoomSDK/LoomSDK/blob/master/sdk/src/loom/Application.ls)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.ls` | [HelloWorld.ls](HelloWorld.ls) Syntax and behavior verified |

</details>
