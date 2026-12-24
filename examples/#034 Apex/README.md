# #034 Apex

## Verified on December 21, 2026 with Salesforce

Execute Anonymous ran the unchanged `hello.apex` in a free Trailhead Playground, a Salesforce Developer Edition org. `System.assertEquals` passed and the debug log shows `USER_DEBUG|[3]|DEBUG|Hello, World!`. [Evidence](verification/native_20261221_salesforce_anonymous.json).

![Debug log rows from the Developer Console](verification/native_20261221_salesforce_log.png)

To repeat it, open the Developer Console, choose Debug > Open Execute Anonymous Window, paste `hello.apex`, select Open Log and choose Execute. A free Salesforce account is required.

## Earlier run on November 18, 2026 (epex interpreter, unofficial, superseded)

The compatible interpreter ran the exact anonymous Apex statements directly as anonymous Apex. System.assertEquals passed and the runtime executed the original System.debug call with the exact greeting.

Run `epex run hello.apex`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_wave736_main.json).

[Earlier evidence](verification/result.json).

<details>
<summary>Earlier instructions and evidence</summary>

Build Hello, World!, check it with System.assertEquals and log it with System.debug in an anonymous Apex block.

## File

- `hello.apex`
- `check.cjs`
- `package.json`

## Toolchain and verification

Node.js v22.20.0; @apexdevtools/apex-parser 5.2.0 (community parser). behavior: Salesforce CLI and authenticated development org.

Run the commands in the example folder. `package.json` pins the community
parser at version 5.2.0. `check.cjs` collects errors of the lexer and the
parser and uses the appropriate `anonymousUnit` entry point for an anonymous block.

```powershell
npm install
node check.cjs
```

To complete the behavior use an authenticated development org, replacing
`ALIAS` with your alias; also record `sf --version` and the log returned.

```powershell
sf apex run --file hello.apex --target-org ALIAS
```

The result of the local parser attests the grammar accepted by the community
toolchain. Type checking and `System.assertEquals` will be carried out by
the Salesforce platform only in the still pending test.

## Expected result

Local check: zero lexer/parser errors, exit 0. On Salesforce: assertEquals passes and the log USER_DEBUG contains Hello, World!.

## State of the test

syntax and behavior verified on 2026-12-21 (see the top of this page).

syntax checked by the community ANTLR parser (not counted); this check does not compile Salesforce or Apex assets.

Actual Windows x64 test of 2026-10-08T11:01:56.068379+00:00: [log](verification/result.json).
The log includes the SHA-256 hash of the source, observed versions, commands, exit codes, stdout and stderr.

## Primary sources

- [https://github.com/apex-dev-tools/apex-parser](https://github.com/apex-dev-tools/apex-parser)
- [https://developer.salesforce.com/docs/platform/sfdx-dev/guide/sfdx-dev-develop-apex-run-anon.html](https://developer.salesforce.com/docs/platform/sfdx-dev/guide/sfdx-dev-develop-apex-run-anon.html)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.cls` | [CorpusGreeting.cls](variants/ext-cls-2e636c73/CorpusGreeting.cls) created; verification pending |
| `.apex` | [hello.apex](hello.apex) syntax and behavior verified |
| `.trigger` | [hello.trigger](variants/ext-trigger-2e74726967676572/hello.trigger) created; verification pending |

</details>
