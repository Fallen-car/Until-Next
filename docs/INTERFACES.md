# Shared interfaces

These are the lead's initial contracts for Bluetooth, Security and App. The
shared Dart types live in `lib/core/transport_contract.dart` and
`lib/core/app_contracts.dart`. Keep the transport layer independent of page
content and cryptographic keys.

## Bluetooth

`lib/core/transport_contract.dart` is the Dart boundary. A BLE transport:

- advertises only a short-lived rendezvous token, never a name, circle ID,
  page or key;
- discovers and connects peers by an ephemeral transport ID;
- sends and receives opaque binary frames;
- reports link lifecycle and RSSI as transport observations only.

BLE addresses, RSSI and successful relaying are not authenticated identities
or proof that a member qualifies for a meeting.

## Security

Security authenticates the peer and frame after transport delivery, and owns
all identity keys, circle epoch keys, Shamir shares, page encryption, encrypted
storage keys and backup passphrases. App and Bluetooth must never receive raw
private keys or Shamir shares. Use libsodium for cryptographic operations and
the pinned Shamir candidate recorded in `DECISIONS.md`; do not implement
cryptographic primitives.

Security implements `DiaryRepository` and `PageSecurity` from
`lib/core/app_contracts.dart`. Persist only sealed page payloads before opening.
Opening is exposed as a repository operation after the meeting quorum is
verified.

## App

App uses `DiaryRepository`, `PageSecurity` and `MeetingService` for profile,
circles, pages, meetings and reminders. It passes a draft to `sealPage` once,
then discards the draft. It cannot query sealed page plaintext or edit a sealed
page. Page plaintext is returned only by `MeetingService.revealNext`, after
the service has accepted a completed meeting.

QR invite payloads come from `DiaryRepository.createInvite`; joining consumes
that opaque payload. Encrypted backup import/export is provided by
`BackupService` and requires a user-entered passphrase.

Security provides
`Future<AppDependencies> createAppDependencies({required BleTransport transport})`
from `lib/security/bootstrap.dart`. The lead wires that factory into
`lib/main.dart` after integrating the feature branches; App builds an
injectable `UntilNextApp(dependencies: ...)` for production and widget tests.
`AppDependencies` deliberately does not expose `BleTransport`; Security alone
coordinates authenticated envelopes over the transport.

## Integration

The transport's `FrameReceived` bytes are untrusted until Security verifies
them. Security's verified message result is the only input to meeting,
transfer and page state changes. `MeetingService` owns the 7-second hold,
quorum and meeting completion state; App only drives the hold gesture and
requests one page at a time after completion. Failures must propagate to UI or
logs, not become successful empty results.
