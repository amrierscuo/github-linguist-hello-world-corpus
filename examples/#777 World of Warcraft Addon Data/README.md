# #777 World of Warcraft Addon Data

## Verification status

Syntax and behavior: **verified** on 2026-12-22 in the World of Warcraft 12.1.7.71586 retail client on Windows 11, with a free trial account. The client accepts `Greeting.toc`, loads `Greeting.lua` and shows `Hello, World!` in the chat window.

![Chat window with Hello, World!](verification/native_20261222_wow_chat.png)

The sample was updated for this run. The client marked the earlier file, with `## Interface: 110200`, as Incompatible, even with **Load out of date AddOns** enabled. The line is now `## Interface: 120107`, the number for version 12.1.7; nothing else changed.

![AddOn List with the earlier and the current file](verification/native_20261222_wow_addon_list.png)

To repeat the check:

1. Copy `Greeting.toc` and `Greeting.lua` to `World of Warcraft/_retail_/Interface/AddOns/Greeting`.
2. Start the client. On the character screen, open **AddOns** and make sure **Hello, World!** is enabled.
3. Enter the world and read the chat window. Type `/reload` to run the add-on again.

If a later version of the game marks the add-on as Incompatible, update the `## Interface:` number.

[Client version, steps, control and SHA-256](verification/native_20261222_wow_retail_12_1_7.json).

## Reference run on November 18, 2026 (unofficial, not counted)

This run used the earlier file, with `## Interface: 110200`. The compatible addon loader opened the exact original TOC, selected its referenced Lua file and executed it. Its chat hook received the exact greeting.

Run `npm ci --ignore-scripts; node build.cjs; node check.cjs`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_wave736_main.json).

[Earlier evidence](verification/native.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry `World of Warcraft Addon Data`, type `data`, language_id `396`.

Original World of Warcraft addon: the TOC Greeting.toc declares title and version and loads Greeting.lua, which prints `Hello, World!`.

## Toolchain and reproduction

World of Warcraft native addon loader, unavailable / not verified. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

The Interface 110200 field declares an 11.2.0 retail target, not a claim of compatibility with any future version. For other clients, please explicitly update that target and check with the client loader. Source: original Blizzard UI sources distributed in the indicated mirror.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
In the compatible client, place Greeting.toc and Greeting.lua in Interface/AddOns/Greeting; enable the addon; reload the interface and watch the greeting in the chat.
```

Expected result: The client accepts Greeting.toc, loads Greeting.lua and shows Hello, World! in the chat window.

## Status and evidence

Artifact **created**; syntax verification **pending**; behavioral verification **pending**.

The TOC title and the script have a real purpose, but a Lua test alone would not attest the TOC loading: both flags remain false.

Remaining requirements:

- World of Warcraft client and addon loader absent; TOC metadata and script are created, loading not tried.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://github.com/Gethe/wow-ui-source](https://github.com/Gethe/wow-ui-source)
- [https://raw.githubusercontent.com/Gethe/wow-ui-source/live/Interface/AddOns/Blizzard_APIDocumentation/Blizzard_APIDocumentation.toc](https://raw.githubusercontent.com/Gethe/wow-ui-source/live/Interface/AddOns/Blizzard_APIDocumentation/Blizzard_APIDocumentation.toc)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.toc` | [Greeting.toc](Greeting.toc) verified in the World of Warcraft client |

</details>
