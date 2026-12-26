# Implementation plan

This is the work split from the builder prompt. The Flutter project exists,
but there is not yet a Git repository or a device-tested Bluetooth foundation.
Create the branches before parallel feature work; real-device validation
remains a required acceptance gate.

## Shared interfaces

- **Security -> Bluetooth:** Security owns authenticated, encrypted message
  envelopes. Bluetooth transports opaque bytes and reports authenticated peer
  identities; it never reads page content, circle private keys or shares.
- **Bluetooth -> App:** Bluetooth exposes discovery, connection, message
  delivery, relay and resumable-transfer state. It does not decide whether a
  meeting qualifies or open pages.
- **App -> Security:** App requests page sealing/opening through typed
  operations. It never handles raw key material or Shamir shares.
- Agree the concrete Dart API and native payload format before agents work in
  parallel. The Bluetooth spike must validate the native BLE constraints first.

## Agent tasks

| Agent | Proposed branch | Files owned | Written task and definition of done |
| --- | --- | --- | --- |
| Bluetooth | `feature/bluetooth` | `lib/transport/`, `android/app/src/main/kotlin/com/untilnext/until_next/ble/`, `ios/Runner/BLE/`, platform BLE/camera permission declarations, `test/transport/`, `docs/BLUETOOTH_SPIKE.md` | Implement BLE discovery, peer-to-peer transfer, gossip relay and resumable transfer against `BleTransport`; use the plugin's central and peripheral roles. Done when software tests pass and the 3-phone mixed-platform spike procedure/results are recorded; clearly mark physical-device results not run. |
| Security | `feature/security` | `lib/security/`, `rust/vsss-bridge/`, `test/security/`, security-specific docs | Implement `DiaryRepository`, `PageSecurity` and `MeetingService`. Integrate libsodium and the pinned audited Shamir candidate without custom cryptography; implement identity, page sealing/opening, key shares, encrypted storage and backup. `MeetingService` alone authorizes page reveal. Done when too-few-share, successful recovery, storage confidentiality and restore tests pass and audit/dependency limits are recorded. |
| App | `feature/app` | `lib/app/`, `assets/fonts/`, `test/widgets/` | Implement the specified screens, animation, navigation, reminders, custom couple events and accessibility against shared contracts. Provide an injectable `UntilNextApp(dependencies: ...)`; do not edit `lib/main.dart`, which the lead wires after integrating dependencies. Done when widget tests pass, Bricolage Grotesque is bundled, and reduced motion/44-point target/contrast requirements are handled. |
| QA | `feature/qa` | `test/acceptance/`, `integration_test/`, `docs/TEST_REPORT.md` | Map SRS acceptance and failure cases to tests, including group thresholds, transfer interruption, restart reminders and accessibility. Done when the report lists pass/fail/not-run evidence and explicitly separates real-device results. |
| Reviewer | `review/all-merges` | No feature files; review comments only | Review every proposed merge for requirement coverage, privacy/security regressions, test evidence and scope. Done when each merge has a written approval or actionable findings; never write feature code. |

`lib/core/` contains lead-owned shared contracts and should not be changed by
feature agents without coordination. Only the lead merges to `main`, after
formatting, analysis, tests and Reviewer approval. The worktrees are created;
feature agents are being started.
