# Milestones

Phase 0 completed the environment inventory, reference source review and technical plan. Phase 1 implements the first playable slice. Owner playtesting is next.

## First playable slice

1. Create a portrait iPhone app and unit test target. Boot the SwiftUI host with a SpriteKit starfield on iPhone 17e.
2. Draw the ship, clamp relative drag to the visible field, and fire forward on an active-time cadence. Test steering on opposite edges and after lifting the finger.
3. Spawn repeating Scout formations. Add shot and ship contacts, single-credit scoring, three-hit hull and brief damage protection.
4. Stop on lethal damage. Show score and a one-tap replay action. Verify a fresh ship, score and firing timer after repeated restarts.
5. Run logic tests and a simulator smoke test. Hand the slice to the owner for thumb response and collision-feel testing before expanding encounters.

## Following milestones

- Phase 2 adds velocity, difficulty, hazards, projectiles, varied encounters and expanded scoring.
- Phase 3 adds power-ups, sectors, elites, records, persistence and full pause controls.
- Phase 4 adds original art, CRT options, audio, haptics and animation.
- Phase 5 completes menus, accessibility, settings and balancing.
- Phase 6 covers hardware profiling, release assets, TestFlight and submission readiness.
