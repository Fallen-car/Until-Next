# QA traceability and test report

**Worktree:** `feature/qa`  
**Evidence snapshot:** 2026-12-26, isolated QA worktree  
**Scope:** SRS in `docs/SRS.md` (cross-checked against the root software
requirements file), shared interfaces in `docs/INTERFACES.md`, and the checked-in
Flutter/platform code. This report describes this worktree only; no result from
another branch is treated as a pass.

## Summary

The checkout contains Flutter scaffolding, shared Dart contracts, and a
placeholder `Hello World!` screen. It has no executable Dart tests and no
`integration_test/` directory; `test/acceptance/` contains only this manual
runbook. There is no application, security, or BLE implementation to exercise
against the SRS. Therefore no SRS acceptance scenario is passed by this
snapshot.

`flutter analyze` passed on the unchanged checkout. `flutter test` did not run
any tests: Flutter returned `Test directory "test" not found.` No acceptance
tests were added here because the current production screen is only a
placeholder and the remaining code is contracts, not behavior; testing
fakes/contracts would not establish product acceptance.

## Status key

- **NOT IMPLEMENTED** — this checkout has no production behavior for the
  requirement, or the required acceptance test does not yet exist.
- **BLOCKED** — execution cannot establish the result until a stated
  implementation, device, or platform prerequisite is available.
- **NOT RUN** — a concrete acceptance run has not been performed. This is
  distinct from a pass; where production support is also absent, both labels
  are shown.

## Requirement traceability

### Purpose, users, and functional requirements

| ID | Measurable acceptance scenario | Expected outcome | Current state / worktree evidence |
| --- | --- | --- | --- |
| SRS-1, scope | With Wi-Fi/mobile data disabled, create and use a circle; inspect app/platform permissions and exercise all supported flows. | Core diary and meeting flows work offline; no account/server dependency, remote unlock, chat, sync, web, or desktop product flow is exposed. | **NOT IMPLEMENTED; NOT RUN.** `lib/main.dart` is a placeholder. No product flows exist to exercise. |
| SRS-2, circles | Create Friend, Couple, and Group circles. Verify Friend = 2 members/2 required; Couple = 2/2; Group opens with strictly more than half, including a 255-member boundary if supported. Add more than one circle for the same profile. | The listed membership/opening rules are enforced and one user can belong to multiple circles. | **NOT IMPLEMENTED; NOT RUN.** `CircleSummary` is only a data contract; no circle behavior exists. |
| FR1 | Save a profile with a name and with/without a photo; restart the app and inspect local data and network activity. | Name/photo persist on-device only; no profile data is sent remotely. | **NOT IMPLEMENTED; NOT RUN.** No profile UI or repository implementation. |
| FR2 | On two nearby phones, scan the other phone’s QR invite and inspect the resulting circle membership and identity-key exchange. Repeat with an invalid/expired invite. | A valid in-person QR invite joins the intended circle and exchanges identity keys; invalid invites do not join. | **NOT IMPLEMENTED; BLOCKED; NOT RUN.** The merged contract now includes `DiaryRepository.createInvite(String circleId)`, but no QR flow, repository implementation, pairing, or key exchange exists. |
| FR3 | In a five-member group, attempt to add a sixth member with two, then three, existing required members present. | Addition is rejected below quorum and accepted only after the group opening rule is met. | **NOT IMPLEMENTED; NOT RUN.** No group-meeting or membership flow. |
| FR4 | As one member, leave and block a circle while other members are absent; then inspect that member’s circle list and attempt future access. | Either action completes without others’ approval and the member cannot continue using the departed/blocked circle. | **NOT IMPLEMENTED; NOT RUN.** Repository signatures exist, but no implementation or UI. |
| FR5 | Submit text of 2,000 characters and one photo, then 2,001 characters and two photos. | The 2,000-character/one-photo page is accepted; excess text or an additional photo is rejected or prevented. | **NOT IMPLEMENTED; NOT RUN.** No page composer or validation. |
| FR6 | Seal a page, then attempt to read/edit it as author and another member before opening; inspect persisted page bytes. | No sealed plaintext is readable or editable by either member before authorized opening; storage contains only sealed payloads. | **NOT IMPLEMENTED; NOT RUN.** No sealing, encrypted repository, or page UI. |
| FR7 | Author deletes an unopened page; try deleting another member’s page and an already opened page. | Author may delete their own unopened page; unauthorized or opened-page deletion is refused. | **NOT IMPLEMENTED; NOT RUN.** No page deletion behavior. |
| FR8 | Seal 3 local pages, then have another phone seal pages without meeting; inspect this phone’s count before and after the meeting. | Own sealed count is 3 before transfer; no information about remote pages appears before meeting. | **NOT IMPLEMENTED; NOT RUN.** No counts or data synchronization behavior. |
| FR9 | Repeat 100 discovery attempts with the app foregrounded, BLE on and internet off; record discovery latency. Build a graph for a group meeting and verify every required pair is at most two hops apart in the same meeting window. | At least 95/100 attempts discover within 10 seconds. Encrypted peer data relays; relay/RSSI alone never qualifies an unauthenticated member as present. | **NOT IMPLEMENTED; BLOCKED; NOT RUN.** No BLE implementation and no Android/iPhone devices connected. The only checked-in transport is an interface contract. |
| FR10 | For every required member, hold continuously for 7 seconds; repeat with an early release and re-hold. | Continuous hold completes at 7 seconds; release resets progress and a fresh 7-second hold is required. | **NOT IMPLEMENTED; NOT RUN.** No hold UI or `MeetingService` implementation. |
| FR11 | Complete a valid meeting with at least two sealed pages available; request pages individually. | Pages transfer, and each is revealed one at a time only after meeting completion. | **NOT IMPLEMENTED; NOT RUN.** No transfer, page repository, or reveal implementation. |
| FR12 | Each member submits one line; try a second line from the same member before the next meeting. | Exactly one line per member is sealed for next time; the second submission is refused or replaces only if product behavior is explicitly approved. | **NOT IMPLEMENTED; NOT RUN.** No line-sealing behavior. |
| FR13 | Complete one ritual for a circle, then attempt a second on the same calendar day; repeat on the next day. | First ritual creates a dated stamp; a second that day is refused; a new day permits another ritual. | **NOT IMPLEMENTED; NOT RUN.** No ritual completion or stamp behavior. |
| FR14 | Leave one group member absent while others open pages; at that member’s next qualifying meeting with a holder, inspect received pages. | The absent member receives the opened pages at the next qualifying meeting, without requiring the original writers to be present. | **NOT IMPLEMENTED; NOT RUN.** No group sync or transfer. |
| FR15 | Disconnect each peer at multiple points during a multi-page transfer, reconnect, and compare page IDs and open status on both phones. | Transfer resumes or rolls back atomically; no page is lost, duplicated, or half opened. | **NOT IMPLEMENTED; BLOCKED; NOT RUN.** No transfer implementation; requires physical BLE-capable phones for end-to-end proof. |
| FR16 | Install fresh, restart, and inspect notification settings; enable a reminder and observe delivery. | Notifications are off by default; only user-enabled reminders are scheduled locally. | **NOT IMPLEMENTED; NOT RUN.** Package dependency exists, but no reminder implementation or permission flow. |
| FR17 | Schedule each of the four standard reminder types. In a Couple circle, add a custom event with name/date/repeat and verify its next occurrence. | Every listed reminder type schedules correctly; custom events are available to couples with the selected name/date/repeat. | **NOT IMPLEMENTED; NOT RUN.** Reminder types are enum values only; no scheduling behavior. |
| FR18 | Schedule overlapping reminders; restart and inspect notification content on the lock screen. | No more than one reminder fires per day; notification text never contains page content. | **NOT IMPLEMENTED; NOT RUN.** No reminder scheduler or notification payload implementation. |

### Security, interface, platform, and backup requirements

| ID | Measurable acceptance scenario | Expected outcome | Current state / worktree evidence |
| --- | --- | --- | --- |
| SEC-1: circle epoch keys | Complete two meetings and compare key identifiers; seal a page after each meeting and attempt decryption using the other epoch’s key. | Each meeting creates a fresh key pair; each page uses the public key for its writing epoch and cannot be opened with the other epoch’s key. | **NOT IMPLEMENTED; NOT RUN.** No security implementation. |
| SEC-2: Shamir shares | For a five-member group, reconstruct with 3 shares, then retry with 2; inspect whether the source private key remains after splitting. | Quorum reconstructs successfully; fewer than quorum cannot; source private key is erased after shares are created. | **NOT IMPLEMENTED; NOT RUN.** No Shamir/key lifecycle implementation. |
| SEC-3: key storage and BLE protection | Inspect platform key stores and capture a BLE session; attempt unauthenticated/tampered-frame injection. | Identity keys are held by iOS Keychain/Android Keystore; BLE traffic is encrypted/authenticated and tampering is rejected. | **NOT IMPLEMENTED; BLOCKED; NOT RUN.** No security/BLE implementation; requires real devices. |
| SEC-4: approved cryptography | Review dependency provenance and implementation; test supported share counts at 2 and 255 and reject 256. | Encryption uses libsodium; Shamir uses the separately audited selected implementation through its 255-share ceiling; no project-written cryptographic primitive is used. | **NOT IMPLEMENTED; NOT RUN.** No crypto implementation to review or exercise. |
| SEC-5: privacy permissions | Inspect Android and iOS entitlements/permissions and observe network traffic during supported flows. | No analytics or ads; no network permission where the platform allows; app functions offline. | **NOT IMPLEMENTED; NOT RUN.** Android main manifest currently declares no `INTERNET` permission, but absence of that declaration alone does not prove runtime privacy or iOS behavior. |
| LIMIT-1: threat boundary | Review product/security documentation and test only the documented casual-peeking threat model. | Documentation does not claim to prevent a modified client from cheating proximity checks or retaining copies. | **NOT RUN.** This is a design limitation in the SRS, not a functional pass criterion; no implemented threat documentation beyond the SRS. |
| UI-1: screens | Navigate Circles, Hold to open, Group gathering, Page reading, Seal a line, and Reminders on each platform. | All six specified screens are available and their primary action completes the corresponding flow. | **NOT IMPLEMENTED; NOT RUN.** Only the placeholder screen is implemented. |
| UI-2: motion | Discover a peer, complete a hold, open a page, and seal a line with motion enabled. | Ring halves join; hold shows ripple and rising vibration; page unfolds; seal animates like a stamp. | **NOT IMPLEMENTED; NOT RUN.** No product animations/haptics. |
| UI-3: reduced motion | Enable each platform’s reduced-motion/accessibility setting and repeat UI-2. | Nonessential animation is disabled while actions remain available. | **NOT IMPLEMENTED; NOT RUN.** No app motion implementation. |
| UI-4: contrast/touch | Measure every screen’s normal text contrast and primary/secondary touch targets at supported text scales. | Text contrast is at least 4.5:1; every touch target is at least 44 logical points in each dimension. | **NOT IMPLEMENTED; NOT RUN.** No product screens to measure. |
| UI-5: screen readers | Using VoiceOver and TalkBack only, navigate to a meeting and complete its hold/ritual. | Controls have understandable accessible names/states and the entire ritual can be completed without sighted touch precision. | **NOT IMPLEMENTED; BLOCKED; NOT RUN.** No product screen or accessibility semantics; physical platform testing required. |
| PLAT-1: OS support | Build, install, launch, and run smoke flows on iOS 16+ and Android 10+. | Both supported OS families install and launch; version limits match the SRS. | **BLOCKED; NOT RUN.** Android SDK license status is unknown. iOS build/signing requires macOS/Xcode and signing setup; this checkout runs on Windows. Gradle currently uses Flutter’s default min SDK rather than asserting the SRS minimum. |
| PLAT-2: permissions | Exercise QR, BLE and notifications on Android 10/11 and current Android/iOS; test grant, deny and revoke paths. | Camera/Bluetooth/notification permissions are requested when needed; Android 10/11 BLE scanning also requests location; denial fails safely and can be retried. | **NOT IMPLEMENTED; NOT RUN.** Main Android manifest and iOS plist contain no product permission declarations or rationale. |
| PLAT-3: discovery performance | Run 100 peer-discovery trials in the mixed-device matrix and calculate successful discoveries under 10 seconds. | At least 95 of 100 attempts discover within 10 seconds. | **NOT IMPLEMENTED; BLOCKED; NOT RUN.** Requires BLE implementation and real Android/iPhone devices. |
| PLAT-4: transfer performance | Transfer 10 pages with photos between peers; time from transfer start to verified completion over repeated trials. | All 10 pages with photos arrive intact within 60 seconds. | **NOT IMPLEMENTED; BLOCKED; NOT RUN.** No transfer implementation or physical BLE devices. |
| PLAT-5: encrypted storage | Seal a page and inspect database files, journals, exports, and backups without app keys. | On-phone database and sealed page data are encrypted; no plaintext page is recoverable from storage before opening. | **NOT IMPLEMENTED; NOT RUN.** No database or storage implementation. |
| BACKUP-1: encrypted export/restore | Export with a passphrase; attempt restore with the correct and incorrect passphrases; compare restored profile/history/key shares. | Export is encrypted; correct passphrase restores the backed-up state; incorrect passphrase is rejected without exposing data. | **NOT IMPLEMENTED; NOT RUN.** The merged contract now declares `BackupService` and includes it in `AppDependencies`; no service implementation or restore behavior exists. |
| BACKUP-2: lost-member recovery | In a pair, remove one member’s phone/share and attempt opening; repeat in a group with exactly quorum shares remaining. | Pair pages requiring the missing share are unrecoverable; a group can still open if enough valid shares remain. | **NOT IMPLEMENTED; NOT RUN.** No backup, key-share, or recovery implementation. |

### SRS acceptance list and open questions

| SRS item | Measurable scenario | Expected outcome | Current state / evidence |
| --- | --- | --- | --- |
| Acceptance: mixed-device offline pairing and ritual | One iPhone and one Android phone, airplane mode on and Bluetooth on: pair, seal a page, complete the ritual, and reveal it. | Full flow succeeds without internet. | **NOT IMPLEMENTED; BLOCKED; NOT RUN.** No app/BLE implementation; no phones connected. |
| Acceptance: sealed storage confidentiality | Seal a page on each platform; inspect app storage before meeting/opening. | Neither phone’s storage reveals page plaintext. | **NOT IMPLEMENTED; NOT RUN.** No encryption/storage implementation. |
| Acceptance: five-person quorum | Five phones in one group; attempt with 2 members, then 3. | Two cannot open; three can. | **NOT IMPLEMENTED; BLOCKED; NOT RUN.** No quorum implementation; physical group-device setup required. |
| Acceptance: interrupted transfer | Disconnect during transfer; reconnect and verify every page and open state. | No page loss or partial opening; transfer resumes or rolls back. | **NOT IMPLEMENTED; BLOCKED; NOT RUN.** No transfer implementation; physical devices required. |
| Acceptance: restart reminders | Schedule reminders, restart the phone before due time, and observe delivery. | Enabled local reminder still fires after restart, without page content on lock screen. | **NOT IMPLEMENTED; BLOCKED; NOT RUN.** No scheduler; requires installed platform build and phone. |
| Open question: scale | Repeat ritual/discovery/transfer measurements with 5, 10, and 20 phones; record latency, failures, OS/device and topology. | Evidence supports an explicit reliability/latency decision for each group size. No threshold is specified by the SRS beyond the stated discovery/transfer targets. | **BLOCKED; NOT RUN.** No group BLE implementation or phones. |
| Open question: two-hop rule | Compare qualifying meeting results for each required-member graph at exactly two hops and at three hops. | Two-hop cases qualify and three-hop cases do not, pending product decision on the proposed rule. | **NOT IMPLEMENTED; NOT RUN.** Proposed rule; no meeting implementation. |
| Open question: mixed-phone BLE | Run the direct, relay, and interrupted-transfer cases on a matrix including Android and iPhone. | Record measured reliability and decide whether the proposed BLE design is viable before release. | **BLOCKED; NOT RUN.** `docs/BLUETOOTH_SPIKE.md` also records the real-device spike as not run. |

## Environment and execution evidence

Commands were run from the QA worktree root:

| Check | Result |
| --- | --- |
| `flutter --version` | Flutter 3.41.6 stable; Dart 3.11.4. |
| `flutter analyze` | **PASS**, “No issues found!” (2.6s) on the unchanged checkout. This is static analysis only, not SRS acceptance. |
| `flutter test` (initial baseline) | **NOT RUN**, exit 1: `Test directory "test" not found.` No pre-existing automated tests were deleted or relaxed. |
| `flutter devices` | Windows desktop, Chrome, and Edge only; no Android or iPhone device connected. |
| `flutter doctor -v` | Android SDK 36.1.0 is installed, but Android license status is unknown. Windows host; no macOS/Xcode/iOS signing toolchain. |
| Android release build | **NOT RUN / BLOCKED** until Android SDK licenses are accepted and the native app is ready. Do not treat Android scaffolding as a passing build. |
| iOS build/signing | **NOT RUN / BLOCKED**; build requires macOS/Xcode. Signing also requires an authorized Apple signing setup; none was available or changed in this QA worktree. |
| Real-device BLE | **NOT RUN / BLOCKED**; no physical devices are connected and there is no checked-in BLE implementation in this worktree. Emulator/browser results cannot satisfy mixed-device BLE acceptance. |

## Contract/integration note

The updated lead contract was merged from `main` as `46b9f0b` after the QA
artifacts were committed. It now specifies `DiaryRepository.createInvite` for
opaque QR payloads, `BackupService` for encrypted export/restore in
`AppDependencies`, and `MeetingService` for meeting operations. App dependencies
do not expose `BleTransport`; `docs/INTERFACES.md` specifies
`createAppDependencies({required BleTransport transport})` so the lead can
wire the transport adapter into Security. QA did not edit lead-owned
`lib/core/` files. The Security bootstrap implementation and lead wiring are
not present in this checkout yet.

## Post-merge validation

After merging `main` at `46b9f0b`, on the resulting QA branch:

| Check | Result |
| --- | --- |
| `dart format --output=none --set-exit-if-changed lib\core\app_contracts.dart lib\core\transport_contract.dart` | **PASS**, 2 files checked, 0 changed. No Dart acceptance test was added. |
| `flutter analyze` | **PASS**, “No issues found!” |
| `flutter test` | **NOT RUN**, exit 1: `test` contains no files matching `_test.dart`. `test/acceptance/README.md` is a manual runbook, not an executable test. |
| `git diff --check` | **PASS**. |

## Integration retest checklist

After App, Security, and Bluetooth work is integrated:

1. Confirm the revised shared signatures compile together; `main` supplies the
   BLE adapter to Security bootstrap, while App depends on repository,
   security, backup, and `MeetingService` abstractions only.
2. Run formatter, `flutter analyze`, and all unit/widget/acceptance tests from
   the integrated tree; include App and Security tests without duplicating
   them in `test/acceptance/`.
3. Build Android after accepting SDK licenses; build and sign iOS on macOS with
   authorized Xcode credentials. Install on Android 10+ and iOS 16+.
4. Execute the manual release gates in
   [`../test/acceptance/README.md`](../test/acceptance/README.md), including
   airplane-mode mixed-device pairing, five-member 3/2 quorum, storage
   confidentiality, interrupted transfer, notification restart, accessibility,
   and 5/10/20-member BLE measurements.
5. Record device/OS versions, topology, trial counts, timings, pass/fail and
   evidence. Simulator/emulator runs do not replace real-device BLE results.
