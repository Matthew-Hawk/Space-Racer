# Architecture

SwiftUI owns navigation, safe-area overlays, settings and results. Flight retains a GameScene, which owns the authoritative GameSession. Flight publishes a snapshot when the HUD or run phase changes. SpriteView hosts that scene throughout SwiftUI view updates.

GameScene translates touch deltas into horizontal steering, advances a bounded simulation delta, positions sprites and delivers SpriteKit contact events. GameSession applies damage, invulnerability, kill credit and scoring using entity IDs so repeat contacts cannot grant the same kill twice. Publish HUD changes only when displayed values change.

The scene removes spent projectiles and offscreen nodes. Give fast shots precise collision detection and a bounded firing cadence. Keep weapon timing, spawn timing and movement tied to active elapsed time. Reset the previous frame timestamp after interruptions.

A terminal damage event freezes the run and yields one result. Restart creates fresh run state. Backgrounding pauses gameplay, and resuming requires player input. Process termination discards the unfinished run. Later, a versioned Codable save will store completed run IDs and bounded rankings, settings and aggregate records. Audio and haptics consume game events independently of scoring.

Begin with a session, a scene, a small configuration type and a SwiftUI host. Add seeded encounter generation, persistence and feedback services in their scheduled phases.
