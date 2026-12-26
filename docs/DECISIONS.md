# Decisions

## 2026-12-26

### Preserve source documents in the requested layout

The original software requirements and screen export are preserved unchanged
at `docs/SRS.md` and `design/Until Next core screens.html`. The screen export
contains Main, Hold, Page, Seal, Group and Remind designs, and uses the
specified cobalt, chalk and marigold palette. The SRS remains authoritative.

### Shamir library candidate: `vsss-rs` 5.4.0

Use only the Shamir GF(256) path from `vsss-rs` 5.4.0 as a library candidate.
Verify support through 255 members with tests before accepting that ceiling.
The project maintainer's public issue response describes three findings from
an external audit, says they were fixed in commit
`e5756a4644c2b6c8686cc15e2bf1cde8d9af43bd`, and says those fixes shipped in
5.4.0. The commit is signed. The crate is dual-licensed Apache-2.0/MIT.

Do not move to later releases or use their additional schemes without reviewing
their audit scope: the current project README says the audits predate newer
features. The audit report and auditor identity are not public; obtain an
independent security review before treating this choice as a security
certification. No cryptographic implementation is to be written in this app.

Evidence:

- [vsss-rs 5.4.0 crate metadata](https://crates.io/api/v1/crates/vsss-rs/5.4.0)
- [Audit findings and release confirmation](https://github.com/mikelodder7/vsss-rs/issues/24)
- [Signed audit-fix commit](https://github.com/mikelodder7/vsss-rs/commit/e5756a4644c2b6c8686cc15e2bf1cde8d9af43bd)
- [Current vsss-rs README and audit-scope note](https://github.com/mikelodder7/vsss-rs)

### Bluetooth behavior remains unproven

The SRS proposes that required members be within two BLE relay hops of one
another during the same seven-second hold. Keep this as a spike hypothesis,
not a proven security property. Do not represent a simulated run as evidence
that mixed iOS/Android Bluetooth works.
