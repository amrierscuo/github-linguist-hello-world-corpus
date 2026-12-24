# #005 ABAP CDS

## Verification status

Syntax and behavior: **pending**. The SAP ABAP Platform, the official toolchain, has not run this sample. Since 2026-12-17 the corpus counts only a language's official or reference toolchain as verification. The the abaplint transpiler 2.14.34 with SQLite run recorded below used an independent, unofficial implementation, so it is kept as reference evidence and is not counted (reopened on 2026-12-18).

## Reference run on November 19, 2026 (unofficial, not counted)

The abaplint parser and relational transpiler translated the original CDS to SQLite. A small adapter routes projected string literals through the transpiler’s existing SQL literal emitter. Querying the generated view after creating and populating its declared client table produced the expected client and greeting.

Run `node literal-projection.cjs && node execute-cds.cjs zi_hello_world.ddls.asddls`.

[Commands, toolchain, output and SHA-256](verification/native_20261119_wave800_main.json).

[Earlier evidence](verification/abaplint.json).

<details>
<summary>Earlier instructions and evidence</summary>

`zi_hello_world.ddls.asddls` defines the view entity `ZI_Hello_World`: for each
client present in the SAP table `T000` it exposes `Client` and the constant value
`Hello, World!` in the `Greeting` column. It is a data definition, not a
program that prints to the console. The expected read does not change `T000`.

## Toolchain and commands

Local parsing: **Node.js 22** and **abaplint 2.120.70**. From the example folder:

```powershell
npm install --prefix .tools --ignore-scripts --no-audit --no-fund @abaplint/cli@2.120.70
node .tools/node_modules/@abaplint/cli/abaplint abaplint.json -f json
```

The `cds_parser_error` rule checks the DDL grammar; expected result:
code 0 and `[]`. The `v758` profile is normalized by this abaplint to `v793`
(on-premise 758 ), visible in the log.

Full check expected: **SAP ABAP Platform with view entity support**,
table `T000` accessible and **ABAP Development Tools (ADT)**. Create a Data
Definition `ZI_HELLO_WORLD`, insert the source and use `Activate` (Ctrl+F3).
Open `Data Preview` (F8) of the activated entity.
`Greeting = Hello, World!`. A compilation separate from activation is not required.

The ADT object must have the same name as the statement: `ZI_HELLO_WORLD`.
`T000` is a dependency on the classic system; the example does not assume that it is
an API released for ABAP Cloud.

## Status and limitations

syntax **verified by the abaplint CDS parser**; behavior **not yet
verified**. `verification/abaplint.json` includes a malformed negative
source, actually rejected. The configuration does not resolve the SAP
dictionary and does not activate the object in the database. The required SAP/ADT system is unavailable
to complete the verification.

## Primary sources

- [SAP, CDS view entities and their use](https://help.sap.com/doc/abapdocu_latest_index_htm/latest/en-US/abencds_v2_views.htm).
- [SAP, DDL rules and single-quoted strings](https://help.sap.com/docs/ABAP_PLATFORM/f2e545608079437ab165c105649b89db/4ed24bd56e391014adc9fffe4e204223.html?version=1709.008).
- [abaplint, `cds_parser_error` and `cds_check_syntax` rules](https://rules.abaplint.org/).

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.asddls` | [zi_hello_world.ddls.asddls](zi_hello_world.ddls.asddls) created; verification pending (unofficial reference run only) |

</details>
