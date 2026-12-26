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
| Bluetooth | `feature/bluetooth` | `lib/transport/`, `android/app/src/main/kotlin/**/ble/`, `ios/Runner/BLE/`, `test/unit/transport/`, `docs/BLUETOOTH_SPIKE.md` | Implement BLE discovery, peer-to-peer transfer, gossip relay and resumable transfer against the agreed opaque-envelope interface. Done when tests pass and the 3-phone mixed-platform spike results are recorded; stop for human device review before security work. |
| Security | `feature/security` | `lib/security/`, `rust/vsss-bridge/`, platform key-storage files under `android/` and `ios/`, `test/unit/security/` | Integrate libsodium and the pinned audited Shamir candidate without custom cryptography; implement identity, page sealing/opening, encrypted storage and backup. Done when too-few-share, successful recovery, storage confidentiality and restore tests pass, with the audit scope recorded. |
| App | `feature/app` | `lib/features/`, `lib/navigation/`, `assets/fonts/`, platform reminder configuration, `test/widget/` | Implement the specified screens, accessibility, motion, reminders and custom couple events against agreed interfaces. Done when widget tests and accessibility checks pass, with design tokens and bundled Bricolage Grotesque applied. |
| QA | `feature/qa` | `test/acceptance/`, `integration_test/`, `docs/TEST_REPORT.md` | Map SRS acceptance and failure cases to tests, including group thresholds, transfer interruption, restart reminders and accessibility. Done when the report lists pass/fail/not-run evidence and explicitly separates real-device results. |
| Reviewer | `review/all-merges` | No feature files; review comments only | Review every proposed merge for requirement coverage, privacy/security regressions, test evidence and scope. Done when each merge has a written approval or actionable findings; never write feature code. |

Only the lead merges to `main`, after formatting, analysis, tests and Reviewer
approval. No branches, agents or merges have been created yet.
