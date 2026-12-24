# #183 Ecere Projects

## Verified on November 19, 2026

The publisher project generator loaded the exact .epj and its source. The native Windows console executable emitted the exact greeting.

Run `epj2make greeting.epj; mingw32-make -f greeting.Makefile; run the generated Windows console application`.

[Commands, toolchain, output and SHA-256](verification/native_20261119_wave800_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Describe an Ecere console project with an eC source that prints Hello, World!.

Canonical type `data`, language_id `98`.

Suggested toolchain: Ecere SDK with Ecere IDE, ecereCOM and epj2make.

From the example directory:

```sh
epj2make greeting.epj
make
./greeting
```

Expected result: project accepted and console program that prints `Hello, World!` followed by a newline.

The .epj retains the documented structure of version 0.2; the support source is eC. A read-only JSON check does not test the project format or Ecere linking.

Initial state: created; syntax and behavioral verification pending. Native toolchain not yet run: syntax and behavior verifications remain pending.

Sources for the language/format and original implementations:

- [Ecere — original console project](https://github.com/ecere/ecere-sdk/blob/master/samples/eC/HelloWorld/HelloWorld.epj)
- [Ecere SDK](https://github.com/ecere/ecere-sdk)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.epj` | [greeting.epj](greeting.epj) Syntax and behavior verified |

</details>
