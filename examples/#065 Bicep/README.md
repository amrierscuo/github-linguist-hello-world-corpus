# #065 Bicep

Canonical entry from the corpus's `reference/languages.yml`. The reference and its order remain unchanged. The source was written for this example.

## Goal

Compile a constant Bicep output greeting = Hello, World!.

The verification runs the compiler and checks the generated ARM output. It does not require Azure credentials or resource deployment.

## Toolchain and reproduction

Microsoft Bicep CLI 0.48.1, official Windows x64

Command from the example folder, with the toolchain indicated available in the PATH. Run the build in a temporary copy to keep the generated files out of the corpus.

```text
bicep build hello.bicep --outfile hello.json
```

```text
Check hello.json: outputs.greeting == {"type":"string","value":"Hello, World!"}.
```

## Expected result and status

Exit 0 and output ARM JSON exactly matching the requested constant.

Artifact created: yes. syntax verified: yes. behavior verified: yes.

The `verification/toolchain.json` log records actual commands, versions/origin of the toolchain, exit codes, stdout/stderr and SHA-256 of the tested sources.

## Primary sources

- https://learn.microsoft.com/azure/azure-resource-manager/bicep/outputs
- https://github.com/Azure/bicep/releases

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.bicep` | [hello.bicep](hello.bicep), [main.bicep](variants/ext-bicepparam-2e6269636570706172616d/main.bicep) created; verification pending |
| `.bicepparam` | [hello.bicepparam](variants/ext-bicepparam-2e6269636570706172616d/hello.bicepparam) created; verification pending |
