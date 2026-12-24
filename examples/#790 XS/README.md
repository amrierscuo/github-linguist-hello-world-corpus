# #790 XS

Canonical entry and order from reference/languages.yml. The source and fixtures are original.

## Goal

Compile a Perl XS extension and read Hello, World! from the C function.

xsubpp really interprets Greeting.xs; GCC generates a shared library that is then imported with XSLoader. The XS function is called from Perl and its value is compared.

## Toolchain and reproduction

Original Perl5.38.2/xsubpp/ExtUtils::MakeMaker, isolated GCC and libperl-dev headers

Commands from the example folder; use tools installed in PATH and a temporary copy for build/output. The test dependencies are isolated in work.

```text
perl Makefile.PL; make; perl verify.pl
```

## Expected result and status

Corpus::Greeting::greeting() returns Hello, World!.

Artifact created: yes. syntax verified: yes. behavior verified: yes.

The verification/toolchain.json log records SHA-256 of the sources, provenance and versions, actual commands, exit/stdout/stderr and test scope.

## Primary sources

- https://perldoc.perl.org/perlxs

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.xs` | [Greeting.xs](Greeting.xs) verified |
