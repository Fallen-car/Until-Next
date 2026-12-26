# Shared interfaces

These are the lead's initial contracts for Bluetooth, Security and App. Keep
the transport layer independent of page content and cryptographic keys.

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

## App

App uses typed repository/use-case operations for profile, circles, pages,
meetings and reminders. It passes a draft to the page vault once, then discards
the draft. It cannot query sealed page plaintext or edit a sealed page.

## Integration

The transport's `FrameReceived` bytes are untrusted until Security verifies
them. Security's verified message result is the only input to meeting,
transfer and page state changes. Agree concrete security-service method
signatures before parallel feature work; failures must propagate to UI or logs,
not become successful empty results.
