# #126 Cloud Firestore Security Rules

## Verified on November 18, 2026

The local official emulator loaded the original rules and the checked-in test driver passed its allow and deny assertions. The demo only used loopback and the emulator UI was disabled.

Run `firebase emulators:exec --only firestore --project demo-corpus "node verify.mjs"`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_main.json).

[Earlier evidence](verification/native.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry `Cloud Firestore Security Rules`, type `data`, `language_id: 407996372`.

Allow public reading of the greetings/hello document only and authenticated creation of the message= Hello, World! field only; deny other writes.

## Toolchain and reproduction

Required native toolchain unavailable or not configured, unavailable version / not verified. Test environment: **Windows x64**.

package.json pins firebase 13.0.0, @firebase/rules-unit-testing 6.0.0 and firebase-tools 15.33.0. firebase.json configures Firestore on 127.0.0.1:8788. Run in a working copy with a compatible Node and the JDK required by the Firebase Emulator Suite. The project ID demo-corpus is local; no cloud account or deployment is needed.

Command/procedure from the example directory, except the build directory explicitly indicated:

```text
npm install; npx firebase emulators:exec --only firestore --project demo-corpus "node verify.mjs"
```

Expected result: Local emulator loads firestore.rules; tests pass for greeting, authorization, fields, path, update and delete.

## Status and evidence

Artifact **created**; syntax verification **pending**; behavioral verification **pending**.

verify.mjs uses the real testing SDK and the real emulator: it distinguishes authenticated and anonymous users and includes negative checks. Here the dependencies/emulator are not configured and the tests have not been performed; no positive flags are attributed to the rules alone.

Remaining requirements:

- Firebase Firestore rules emulator and unit test client are not installed/configured; no cloud deployment is needed.

Actual log: [native.json](verification/native.json), with commands, exit codes, stdout/stderr,
toolchain versions and SHA-256 values for the artifacts. The `path_normalization` property documents
local path replacements. `<corpus>` identifies the related files included in the
final corpus, which were first verified in the staging directory.
The sources remain those identified by checksums. Availability checks of the
tools alone do not attest parsing or execution.
Dependencies and products stay in the work directory and are not included in the corpus.

## Primary sources

- [https://firebase.google.com/docs/firestore/security/get-started](https://firebase.google.com/docs/firestore/security/get-started)
- [https://firebase.google.com/docs/rules/unit-tests](https://firebase.google.com/docs/rules/unit-tests)
- [https://firebase.google.com/docs/emulator-suite/connect_firestore](https://firebase.google.com/docs/emulator-suite/connect_firestore)

</details>
