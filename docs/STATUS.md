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
- Identified `vsss-rs` 5.4.0 as a Shamir candidate: the project maintainer
  disclosed external-audit findings and a signed fix commit, released in 5.4.0.
  The audit report itself is not public, so this is a candidate, not a security
  sign-off.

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

## Next

1. Complete and analyze the software BLE spike.
2. Run it on at least three real phones (Android and iPhone), with Bluetooth on
   and internet unavailable; record discovery, message exchange, relay and
   interrupted-transfer results.
3. Stop for human review of the real-device results before proceeding to the
   security core.

## Known limits

- App features, installable builds, and SRS acceptance tests are not yet
  complete.
- Simulator/emulator results cannot establish mixed-device BLE reliability.
- The public `vsss-rs` audit report and auditor identity were not available for
  review; only the maintainer's disclosed findings and remediation are
  verifiable from public sources.
- The installed Flutter SDK is 3.41.6; Android SDK licenses are not accepted.
- The selected `sodium` 3.x binding uses the now-discontinued `sodium_libs`
  companion package to bundle libsodium on the installed Dart SDK. Treat this
  as a release blocker unless its binary provenance and maintenance posture
  are independently resolved.
