# Until Next status

Updated: 2026-12-26

## Overall

**In progress: Flutter implementation.** Android/iOS project scaffolding and
dependency resolution are complete. The mixed-device BLE spike is not yet
implemented or tested. Real-device acceptance requires at least three phones,
including Android and iPhone. This machine has no connected phones; iOS builds
also require macOS and Xcode.

## Done

- Read the SRS and the six-screen design export.
- Copied the source requirements to `docs/SRS.md` and the design export to
  `design/`.
- Generated the Android and iOS Flutter project and resolved the initial
  platform dependencies.
- Created isolated Git worktrees for Bluetooth, Security, App, QA and Reviewer.
- Completed review of the mandatory Security dependency gate; it failed.
  `vsss-rs` 5.4.0 is
  blocked: its audit report, auditor identity/qualifications, exact scope and
  independent evidence of fixes in this release are not publicly inspectable.
  The library documents identifiers 1–255, but that does not satisfy the
  separate-audit requirement. Security core implementation has not started.
- Reviewed the locked `sodium` 3.4.0 / `sodium_libs` 3.3.0 provenance and SDK
  posture. Pub.dev marks `sodium_libs` discontinued; its declared SDK floors
  include the installed SDK, but that alone does not establish a safe current
  native build. Sodium 4.0.0 supports Dart 3.11 by declaration and removes the
  companion-package requirement; a compatible version and real platform
  builds still need validation before release.

## In progress

- Implementing BLE transport with `bluetooth_low_energy` 6.2.1, which exposes
  central and peripheral roles. It has not been tested on a phone yet.
- Feature work is assigned on the isolated branches listed in `PLAN.md`.

## Blocked

- Mixed-device BLE discovery, exchange, three-phone relay and resume testing:
  requires physical Android and iOS devices.
- Android builds: Flutter reports Android SDK license status as unknown.
- iOS builds and signing: require macOS/Xcode; no signing credentials will be
  created or changed.
- Real-device tests remain pending; no phone is connected to this machine.
- Security core: stop until a credible public independent audit of the exact
  Shamir implementation/version is available, with named/qualified auditor,
  explicit scope and independently traceable fixes. Do not substitute an
  unaudited library or write custom cryptography.

## Next

1. Complete and analyze the software BLE spike.
2. Run it on at least three real phones (Android and iPhone), with Bluetooth on
   and internet unavailable; record discovery, message exchange, relay and
   interrupted-transfer results.
3. Stop for human review of the real-device results.
4. Keep Security core blocked until the audit evidence listed in
   `DECISIONS.md` satisfies the mandatory gate.

## Known limits

- App features, installable builds, and SRS acceptance tests are not yet
  complete.
- Simulator/emulator results cannot establish mixed-device BLE reliability.
- The public `vsss-rs` audit report, auditor identity/qualifications, exact
  audit scope and independent fix verification were not available. See
  `DECISIONS.md`; the candidate fails the mandatory gate.
- The installed Flutter SDK is 3.41.6; Android SDK licenses are not accepted.
- The locked `sodium_libs` 3.3.0 meets declared SDK floors but is discontinued
  and outdated; compatibility by version constraints is not a release safety
  validation. See `DECISIONS.md` for replacement and provenance evidence.
