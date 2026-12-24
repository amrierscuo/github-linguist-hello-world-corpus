# #438 Modelica

## Verified on November 18, 2026

The original Modelica script compiled and simulated the original model and its initialization emitted the exact greeting.

Run `MODELICAPATH=<Modelica libraries> omc run.mos`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_wave736_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Simulate a Modelica model that prints the greeting in the initial algorithm.

Canonical type `programming`, language_id `233`.

Suggested toolchain: OpenModelica omc and Modelica Standard Library.

From the example directory:

```sh
omc run.mos
```

Expected result: model loaded and simulated; stdout/log contains Hello, World!.

Streams.print is performed during initialization. The model does not change external devices.

Initial state: created; syntax and behavioral verification pending. Toolchain not yet run: syntax and behavior remain pending.

Sources:

- [Modelica — language and specification](https://specification.modelica.org/maint/3.6/)
- [OpenModelica — scripting](https://openmodelica.org/doc/OpenModelicaUsersGuide/latest/scripting_api.html)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.mo` | [Hello.mo](Hello.mo) Syntax and behavior verified |

</details>
