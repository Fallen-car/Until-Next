# Until Next: software requirements

Draft 1, 26 December 2026. Android and iOS.

## 1. Purpose and scope

Until Next is a shared diary for friends, couples and groups. Entries are sealed when written and open only when members meet and complete a short ritual over Bluetooth.

Version 1 works with no internet, account or server. It excludes remote unlocking, chat, cloud sync, web and desktop.

## 2. Users and *circles*

| Circle | Members | Needed to open |
| --- | --- | --- |
| Friend | 2 | 2 |
| Couple | 2 | 2, plus custom events |
| Group | 3 or more, no app-set cap (technical ceiling 255) | More than half |

A person can belong to several circles.

## 3. Functional requirements

### Circles and pairing

- FR1: A user creates a profile with a name and optional photo, stored only on the phone.
- FR2: Members join a circle in person by scanning a QR code, which exchanges identity keys.
- FR3: Adding a member to a group needs a meeting that meets the opening rule.
- FR4: Any member can leave or block a circle without the others’ approval.

### Writing

- FR5: A page holds up to 2,000 characters and one photo.
- FR6: Once sealed, a page cannot be reread or edited by anyone, including its author, until opening.
- FR7: The author can delete an unopened page.
- FR8: The app shows the user’s own sealed count. It cannot show what others wrote since the last meeting, because nothing travels between phones until they meet.

### The ritual

- FR9: Phones connect peer to peer over Bluetooth Low Energy while the app is open. Encrypted data spreads by gossip, relaying over several hops where needed. Relaying alone does not prove presence: proposed rule, each required member is within 2 hops of every other and holds during the same window.
- FR10: Required members hold the on-screen circle for 7 seconds. Releasing it restarts the hold.
- FR11: Sealed pages transfer between phones, then open one at a time.
- FR12: Each member may seal one line for next time.
- FR13: A completed meeting adds a dated stamp. One ritual per circle per day.
- FR14: Absent group members receive opened pages at their next meeting with a member who has them.
- FR15: An interrupted transfer resumes or rolls back. No page is lost or half opened.

### Reminders

- FR16: Reminders are local notifications, off until the user chooses them.
- FR17: Types: planned meeting, time since last meeting, anniversary, and weekly writing. Couples can also create any custom event, choosing its name, date and repeat.
- FR18: At most one reminder a day. Lock screen text never includes page content.

## 4. Security and privacy

- Each meeting creates a new key pair for the circle. Pages written afterwards are encrypted to its public key.
- The private key is split into one share per member using Shamir secret sharing, then erased. Opening needs the required number of shares.
- Identity keys live in iOS Keychain or Android Keystore. Bluetooth traffic is encrypted and authenticated with them.
- Use libsodium for encryption and a separately audited Shamir implementation (up to 255 shares). No custom cryptography.
- No analytics, ads or network permission where the platform allows.

**Limit:** a modified app could cheat the proximity check or keep copies. The design stops casual peeking, not a determined member.

## 5. Interface and motion

Screens: circles, hold to open, group gathering, page reading, seal a line, reminders.

- Ring halves join when phones find each other.
- A ripple and rising vibration run during the hold.
- Pages unfold, and the seal presses down like a stamp.
- Reduced motion settings turn animation off.
- Text meets 4.5:1 contrast, touch targets are at least 44 points, and screen readers can complete the ritual.

## 6. Platforms and quality

| Item | Requirement |
| --- | --- |
| Versions | iOS 16 and later, Android 10 and later (proposed) |
| Framework | Flutter, with native Bluetooth code where needed (proposed) |
| Permissions | Bluetooth, camera for QR, notifications. Android 10 and 11 also need location permission to scan |
| Discovery | Within 10 seconds in 95% of attempts |
| Transfer | 10 pages with photos within 60 seconds |
| Storage | Encrypted database on the phone |

## 7. Lost phones and backup

A user can export an encrypted backup file protected by a passphrase. Without it, a lost phone loses that member’s history and key share. In a pair, unopened pages then become unrecoverable. A group can still open them if enough shares remain.

## 8. Acceptance tests

- An iPhone and an Android phone complete pairing and a ritual in airplane mode with Bluetooth on.
- A sealed page cannot be read from either phone’s storage.
- A 5-person group opens with 3 and not with 2.
- Disconnecting mid-transfer loses no page.
- Reminders fire after a phone restart.

## 9. Open questions

- At what group size does the ritual become slow or unreliable? Test 5, 10 and 20.
- Is 2 hops the right limit for counting as together?
- Can reliable group Bluetooth be achieved across mixed phones? Prototype this first.
