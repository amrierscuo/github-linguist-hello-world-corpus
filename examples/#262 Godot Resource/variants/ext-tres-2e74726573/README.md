# 0262 Godot Resource: variant `.tres`

Role: Godot 4 resource with a property exported by the Resource script, not a renamed PackedScene tscn.

Version type: **adapted**. Starting model: examples/#262 Godot Resource/hello.tscn; adapted/original content for this suffix.

Original variant adapted to the role of the suffix; the existing main files are not modified. No verification is inherited from the model.

## Verification command or procedure

From the variant directory, except for explicit references to the model. `<output>`
indicates an external temporary directory; dependencies and compiled products are not
part of the deliverable.

```text
Godot 4 in the temporary project: ResourceLoader.load("res://hello.tres"); compare resource.message.
```

Expected result: Hello, World!

## Status

Artifact: **created**.
syntax: **not verified**. behavior: **not verified**.
No positive flag is inherited from the main sample or another suffix.
Checking only the bytes or metadata does not establish parsing or execution.

Remaining requirements:
- The variant has not yet been checked with the native toolchain indicated.

## Primary sources

- [https://docs.godotengine.org/en/stable/contributing/development/file_formats/tscn.html](https://docs.godotengine.org/en/stable/contributing/development/file_formats/tscn.html)
- [https://docs.godotengine.org/en/stable/classes/class_packedscene.html](https://docs.godotengine.org/en/stable/classes/class_packedscene.html)
- [https://github.com/godotengine/godot/releases](https://github.com/godotengine/godot/releases)
- [https://github.com/github-linguist/linguist/blob/main/lib/linguist/languages.yml](https://github.com/github-linguist/linguist/blob/main/lib/linguist/languages.yml)
- [https://docs.godotengine.org/en/stable/tutorials/scripting/resources.html](https://docs.godotengine.org/en/stable/tutorials/scripting/resources.html)
