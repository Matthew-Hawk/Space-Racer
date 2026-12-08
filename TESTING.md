# Verification

Phase 0 verified the Xcode version, SDK inventory, simulator device list and public reference source. Phase 1 subsequently added the native app and test targets.

## Phase 1 results

The Debug simulator target and unsigned Release iPhone target compiled with Xcode 27.2. All three GameSession XCTest cases passed on macOS. The app launched on the iPhone 17e simulator after a first-boot migration failure and restart. The simulator suite was interrupted for the owner’s Xcode playtest. Interactive scoring, steering feel, device performance and the UI smoke test still require verification.

## Playtest procedure

For Phase 1, exercise score-once behavior, post-hit invulnerability, fatal damage, frozen inactive time and clean restart in deterministic unit tests. In Simulator, drag from both sides, lift and retouch away from the ship, let shots hit a Scout and observe score. Take three spaced hits and confirm that firing and scrolling stop. Replay and repeat. Switch apps mid-run and check for time jumps.

Repeat on a compact iPhone profile and a larger Pro profile. On a physical phone assess thumb reach, touch latency, hit fairness and sustained frame pacing with Instruments. Record device, OS, build, duration and observed issues.

Add seeded encounter, power-up expiry, persistence migration and duplicate run-record tests as those systems land.
