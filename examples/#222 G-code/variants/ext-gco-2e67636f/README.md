# 0222 G-code: variant `.gco`

Role: File of the same G-code dialect: the check stays offline, with the model's data/objective.

Variant type: **alias**. Byte-identical copy of examples/#222 G-code/hello.gcode

Byte-identical copy of the stated model: byte equality is not equivalent to a new toolchain test on the new suffix.

## Verification command or procedure

From the variant directory, except for explicit references to the model. `<output>`
indicates an external temporary directory; dependencies and compiled products are not
part of the deliverable.

```text
Offline parser of the same G-code variant as the model: read hello.gco and check the command sequence without sending the commands to a machine.
```

Expected result: The M117 command has the message Hello, World!; it contains no movement instructions.

## Status

Artifact: **created**.
syntax: **not verified**. behavior: **not verified**.
No positive flag is inherited from the main sample or another suffix.
Checking only the bytes or metadata does not establish parsing or execution.

Remaining requirements:
- The variant has not yet been checked with the native toolchain indicated.

## Primary sources

- [https://marlinfw.org/docs/gcode/M117.html](https://marlinfw.org/docs/gcode/M117.html)
- [https://github.com/AndyEveritt/GcodeParser](https://github.com/AndyEveritt/GcodeParser)
- [https://github.com/github-linguist/linguist/blob/main/lib/linguist/languages.yml](https://github.com/github-linguist/linguist/blob/main/lib/linguist/languages.yml)
