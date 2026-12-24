# #542 Pod 6

Canonical entry and order of reference/languages.yml. Original document.

## Goal

Parse and render a Pod6/Rakudoc document with Hello, World!.

Original Pod6 document actually parsed and rendered by Rakudo. The driver uses the relocated MoarVM runtime; the verification concerns Pod6 documentation, not Perl POD5.

## Toolchain and reproduction

Original Rakudo/MoarVM2022.12, Pod6 parser and Pod::To::Text renderer. Versions/origin and SHA-256 in the log; isolated dependencies in work.

```text
raku --doc=Text hello.pod6
```

## Expected result and status

The rendered text contains Hello, World!.

Artifact created: yes. syntax verified: yes. behavior verified: yes.

verification/toolchain.json records source SHA-256, actual command, exit/stdout/stderr and original runtime. The direct call to MoarVM in the log serves to relocate Rakudo without global installation.

## Primary sources

- https://docs.raku.org/language/pod
- https://rakudo.org/

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.pod` | [hello.pod](variants/pod-539ee4a9/hello.pod) created; verification pending |
| `.pod6` | [hello.pod6](hello.pod6) verified |
