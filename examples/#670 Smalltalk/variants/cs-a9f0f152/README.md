# 0670: Smalltalk: `.cs`

Smalltalk changeset/fileout in Squeak style, distinct from C# and from the gst script.

Origin: original example written for the role of this suffix.

Main artifact: `hello.cs`.

Planned check, from the variant folder:

```text
Squeak/Pharo: fileIn hello.cs; Transcript show: CorpusGreeting message
```

Expected result: imported class returns Hello, World!

Status: created; syntax and behavior not verified.

This variant has not yet been subjected to its original parser/compiler/host.

Primary sources:

- [https://wiki.squeak.org/squeak/1278](https://wiki.squeak.org/squeak/1278)
