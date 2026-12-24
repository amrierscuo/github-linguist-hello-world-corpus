# #036 AppleScript

## Verified on November 22, 2026

The native osacompile accepted the original source on macOS. The compiled script ran with osascript and returned exactly `Hello, World!` with exit code 0.

Run `osacompile -o hello.scpt hello.applescript && osascript hello.scpt`.

[Commands, toolchain, output and SHA-256](verification/native_20261122_wave800_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Return the string Hello, World! from the AppleScript script and have osascript show it on stdout.

## File

- `hello.applescript`

## Toolchain and verification

macOS with the system AppleScript, osacompile and osascript tools; version to be recorded during the macOS test.

Run on macOS from the example folder:

```sh
sw_vers
osacompile -o /tmp/hello.scpt hello.applescript
osascript hello.applescript
```

`return` returns the string to the caller; `osascript` puts the result on
stdout. The separate compilation serves to distinguish the syntax check
from execution. Record macOS/AppleScript version, exit codes and
stdout. No external applications or events sent to other apps are required.

## Expected result

Compilation exit 0. osascript: exit 0 and stdout is exactly Hello, World! followed by a newline.

## State of the test

Syntax and behavior verification pending.

Source compared with Apple documentation. Manual consultation is not a syntax or runtime verification.

Remaining requirements:
- Current Windows environment: AppleScript/macOS runtime unavailable; no AppleScript parser or interpreter executed.

## Primary sources

- [https://developer.apple.com/library/archive/documentation/AppleScript/Conceptual/AppleScriptLangGuide/reference/ASLR_handlers.html](https://developer.apple.com/library/archive/documentation/AppleScript/Conceptual/AppleScriptLangGuide/reference/ASLR_handlers.html)
- [https://developer.apple.com/library/archive/documentation/AppleScript/Conceptual/AppleScriptLangGuide/introduction/ASLR_intro.html](https://developer.apple.com/library/archive/documentation/AppleScript/Conceptual/AppleScriptLangGuide/introduction/ASLR_intro.html)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.applescript` | [hello.applescript](hello.applescript) Syntax and behavior verified |
| `.scpt` | [hello.scpt](variants/ext-scpt-2e73637074/hello.scpt) created; verification pending |

</details>
