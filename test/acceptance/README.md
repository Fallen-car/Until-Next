# Manual acceptance runbook

These procedures are release gates, not executable tests. The current QA
worktree contains only the Flutter placeholder screen and shared contracts;
there is no production behavior here that makes an acceptance widget test
meaningful. Do not substitute fakes or contract-constant tests for the real
cross-device behavior. Add automated acceptance tests only after the relevant
production feature is integrated, and do not duplicate the App/Security agents’
unit or widget tests.

The requirement mapping, expected outcomes, evidence, and current state are in
[`../../docs/TEST_REPORT.md`](../../docs/TEST_REPORT.md). Until implementation
and prerequisites are available, every procedure below is **NOT RUN**; missing
functionality is also **NOT IMPLEMENTED**, and unavailable device/tooling is
**BLOCKED**.

## Required setup and evidence

- Android 10+ phone and iPhone running iOS 16+; add devices for group-size runs.
- Release/test builds installed on every phone. For offline cases enable
  airplane mode, then explicitly turn Bluetooth back on.
- Use non-sensitive synthetic names, pages, photos, and circle data.
- Record test ID, build/commit, phone model, OS version, permission state,
  network/Bluetooth state, circle topology, timestamps, outcome, and sanitized
  logs/screenshots. Never include real diary text or signing credentials.
- Repeat discovery 100 times; record each duration and calculate the number
  completed within 10 seconds. Time the 10-page/photo transfer and record
  whether all content verifies within 60 seconds.

## SRS acceptance procedures

### A-01 — Offline mixed-platform pairing and ritual

1. On one Android and one iPhone, enable airplane mode and then Bluetooth.
2. Create a two-member circle on one phone; display its QR invite and scan it
   from the other.
3. Seal a synthetic page, complete a continuous 7-second hold on both phones,
   transfer the page, and reveal it.
4. Confirm there is no internet connection throughout.

**Expected:** Pairing, quorum, transfer, and reveal all succeed offline. The
page is not readable before the qualifying meeting.

### A-02 — Sealed-page storage confidentiality

1. Seal one synthetic page on Android and one on iOS.
2. Before meeting completion, inspect app-accessible database, journal/cache,
   and backup files using platform-appropriate test tooling.
3. Search for the exact synthetic plaintext and photo markers without
   extracting key material.

**Expected:** Plaintext is absent from persisted sealed-page data; only
encrypted payloads are stored. Do not interpret an inaccessible sandbox as
proof of encryption.

### A-03 — Five-member quorum boundary

1. Pair five phones into one Group circle.
2. Attempt the same ritual with exactly two members present.
3. Reset the attempt and repeat with exactly three members present.

**Expected:** Two cannot complete/open; three can. Record every member’s
authenticated presence and ensure relay alone does not count as attendance.

### A-04 — Interrupted transfer integrity

1. Prepare at least ten distinct synthetic pages, including photos.
2. Disconnect a peer during transfer at an early, middle, and late point.
3. Reconnect and allow the supported resume/rollback behavior to finish.
4. Compare page IDs, counts, payload integrity, and open/sealed state on all
   participants.

**Expected:** Every page is present exactly once and is either wholly sealed
or wholly opened; no partial opening or silent loss occurs.

### A-05 — Reminders survive restart

1. Schedule an enabled local reminder for a known near-future time.
2. Restart the phone before it is due; verify notification permission remains
   granted.
3. Observe delivery and inspect lock-screen text.

**Expected:** The reminder fires after restart, no more than one reminder fires
that day, and no page content appears in notification text.

## Performance and edge coverage

- **Discovery:** 100 trials per device pairing/topology; at least 95 complete
  within 10 seconds.
- **Transfer:** 10 pages with photos complete and verify within 60 seconds.
- **Group scale:** repeat the meeting/discovery/transfer measurements with 5,
  10, and 20 phones; report topology and failures, not just averages.
- **Two-hop boundary:** test authenticated required-member graphs with maximum
  pair distance exactly 2 and then 3; record the product decision for the
  proposed two-hop rule.
- **Reminder privacy:** test all reminder kinds, overlapping schedules,
  permission denial/regrant, and restart.
- **Accessibility:** complete the ritual using VoiceOver and TalkBack; verify
  normal text contrast >= 4.5:1, touch targets >= 44 logical points, and
  reduced-motion settings disable nonessential animation.
- **Permission matrix:** test grant, deny, and revoke for camera, BLE,
  notifications, and Android 10/11 location required for scanning.

## Release gates

- **Real-device BLE — BLOCKED:** requires implemented transport and physical
  Android+iPhone devices; a simulator/emulator does not satisfy the gate.
- **Android build — BLOCKED:** accept Android SDK licenses on the build host
  before running release builds and installing the test app.
- **iOS build/signing — BLOCKED:** build on macOS with Xcode; sign only with an
  authorized Apple setup. Do not create or commit signing credentials.

Do not mark any scenario passed until the integrated implementation, actual
device run, and evidence record are available.
