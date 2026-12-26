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
- Identified `vsss-rs` 5.4.0 as a Shamir candidate: the project maintainer
  disclosed external-audit findings and a signed fix commit, released in 5.4.0.
  The audit report itself is not public, so this is a candidate, not a security
  sign-off.

## In progress

- BLE transport implementation, based on a plugin that exposes both central
  and peripheral roles. No transport has been tested on a phone yet.
- Agreeing the Dart transport and security interfaces before feature work
  proceeds in parallel.

## Blocked

- Mixed-device BLE discovery, exchange, three-phone relay and resume testing:
  requires physical Android and iOS devices.
- Android builds: Flutter reports Android SDK license status as unknown.
- iOS builds and signing: require macOS/Xcode; no signing credentials will be
  created or changed.
- Feature branches and parallel agents: this directory was not a Git
  repository when work began. No branches or agents have been created yet.

## Next

1. Establish the BLE spike in a Git worktree using the central/peripheral API.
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
