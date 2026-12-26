# Bluetooth feasibility spike

## Status

**Not run; blocked on real devices.** No BLE implementation or transport
library has been selected. The available Flutter devices are Windows, Chrome
and Edge; none can validate native Android/iOS BLE. Flutter also reports the
Android SDK licenses as unknown, and this Windows host cannot build iOS apps.

## Required experiment

Run with at least three phones, including both Android and iPhone, with
internet disabled and Bluetooth enabled:

1. Measure discovery time across repeated attempts against the SRS target of
   under 10 seconds in 95% of attempts.
2. Exchange an authenticated encrypted test envelope directly between peers.
3. Relay it over multiple hops and confirm all intended peers receive it.
4. Interrupt transfer, reconnect, and verify resume or rollback without loss
   or duplicate application.
5. Repeat with foreground app behavior and record OS/device versions, BLE
   permissions, failures and timings.

Do not send diary content during the spike. Stop for a human to run/review this
experiment on real devices before continuing to the security core.
