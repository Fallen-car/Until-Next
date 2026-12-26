# Decisions

## 2026-12-26

### Preserve source documents in the requested layout

The original software requirements and screen export are preserved unchanged
at `docs/SRS.md` and `design/Until Next core screens.html`. The screen export
contains Main, Hold, Page, Seal, Group and Remind designs, and uses the
specified cobalt, chalk and marigold palette. The SRS remains authoritative.

### Security implementation gate: blocked

Do not implement Security core or use `vsss-rs` 5.4.0 until its Shamir
implementation has a credible, inspectable independent audit. The SRS requires
a separately audited Shamir implementation; this candidate does not meet the
gate because there is no public report, named and qualified auditor, stated
scope/version, or independent evidence that the findings were fixed and
verified in this exact release.

The public project issue records three alleged audit findings: biased GF(256)
random generation (odd-only values), rejection of zero polynomial
coefficients, and saturating GF(256) identifier increments producing duplicate
indices. The maintainer says they were fixed in commit
`e5756a4644c2b6c8686cc15e2bf1cde8d9af43bd` and released in 5.4.0. The commit
is signed and changes the crate version to 5.4.0, but the issue author asks for
the report and the maintainer replies, “Its not my report to post.” The issue
does not name the auditor or describe their qualifications, audit scope,
reviewed commit/version, or independent verification of the fixes. The 5.4.0
tagged README still says the implementation is under audit and results will be
published later. A maintainer's summary and signed code commit are not a
substitute for the requested audit evidence.

The 5.4.0 README documents a sequential participant generator that defaults to
identifiers 1 through 255, and documents `u8` share identifiers. This is
evidence of documented 255-share capacity, not evidence that the candidate
passes the audit gate or our own maximum-size acceptance tests. Do not adopt
the library or write replacement/custom Shamir code while blocked.

Evidence reviewed:

- [vsss-rs 5.4.0 crate metadata](https://crates.io/api/v1/crates/vsss-rs/5.4.0)
- [5.4.0 tagged README: 1–255 participant numbering and audit notice](https://github.com/mikelodder7/vsss-rs/blob/v5.4.0/README.md)
- [Public issue with findings, release claim, and unavailable report](https://github.com/mikelodder7/vsss-rs/issues/24)
- [Signed commit claimed to fix the findings and set version 5.4.0](https://github.com/mikelodder7/vsss-rs/commit/e5756a4644c2b6c8686cc15e2bf1cde8d9af43bd)

### libsodium Dart binding and SDK check

The locked binding is `sodium` 3.4.0 with `sodium_libs` 3.3.0. Pub.dev marks
`sodium_libs` discontinued and replaced by `sodium`; 3.3.0 was published on
2024-10-22 and contains embedded libsodium binaries. Its declared floors (Dart
3.5.0, Flutter 3.24.0) include this machine's Dart 3.11.4 / Flutter 3.41.6,
but that establishes only solver compatibility, not a verified current-SDK
native build or a satisfactory binary maintenance/provenance posture. Do not
claim the locked companion is safe for release.

The binding is published on pub.dev by verified publisher `skycoder42.de` and
maintained in the public `Skycoder42/libsodium_dart_bindings` repository. Its
current migration guidance removes `sodium_libs`: sodium 4 uses Dart native
asset build hooks to build native libsodium instead. Sodium 4.0.0 declares
Dart `^3.11.0`, so it is compatible by its declared Dart floor with the
installed SDK; newer sodium releases have raised that floor. The current
package is actively released, but provenance and successful Android/iOS
builds of the selected compatible version still need to be recorded before
release. This is a separate dependency follow-up, not permission to bypass the
Shamir audit gate.

Evidence reviewed:

- [Locked sodium 3.4.0 package](https://pub.dev/packages/sodium/versions/3.4.0)
- [Locked sodium_libs 3.3.0 metadata and SDK constraints](https://pub.dev/api/packages/sodium_libs/versions/3.3.0)
- [sodium_libs discontinuation and migration guidance](https://pub.dev/packages/sodium_libs)
- [sodium 4.0.0 SDK constraint](https://pub.dev/api/packages/sodium/versions/4.0.0)
- [Binding repository and maintenance history](https://github.com/Skycoder42/libsodium_dart_bindings)

### Bluetooth behavior remains unproven

The SRS proposes that required members be within two BLE relay hops of one
another during the same seven-second hold. Keep this as a spike hypothesis,
not a proven security property. Do not represent a simulated run as evidence
that mixed iOS/Android Bluetooth works.
