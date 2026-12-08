# Development rules

Read the roadmap and relevant design documents before each phase. Present the scope, risks, consequential decisions and a short checklist for product-owner approval before implementing gameplay.

Use native Swift, SwiftUI and SpriteKit. Keep the app offline and dependency-free unless a specific benefit warrants review. Keep balances in configuration, model rules independently testable, and per-frame positions out of SwiftUI. Preserve relative one-finger steering and automatic fire. Each run starts with identical combat capability.

Build incrementally. Record exactly which tests ran and on which simulator or phone. Update the changelog and roadmap as milestones land. Use ordinary commits and pushes. App Store submission requires explicit owner approval.
