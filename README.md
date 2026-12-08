# Space Racer

*No finish line. Just one more run.*

Space Racer is a portrait, offline iPhone arcade shooter. Drag to steer, fire automatically and chase a personal best as velocity climbs.

## Development status

The Phase 1 prototype is playable. Drag horizontally anywhere on the field. Each Scout destroyed earns 100 points. Three spaced hits end the run. Tap Play Again for a fresh ship.

## Development environment

The Mac has Xcode 27.2 (27B52) and the iOS 27.2 device and simulator SDKs. Available iPhone simulator profiles include iPhone 17e, iPhone 17, iPhone Air and iPhone 18 Pro / Pro Max. Use one simulator at a time on the 8 GB development Mac.

Target iOS 16.0 for the first slice. It supports SwiftUI SpriteView, SpriteKit, ObservableObject and the planned native feedback APIs. This keeps older iPhones eligible. Testing on the installed 27.2 runtime covers that runtime only.

## Running the first slice

Open **Space Racer.xcodeproj**, choose the **Space Racer** scheme and iPhone 17e simulator, then press Command-R. Press Command-U for the logic and UI tests. To check your local toolchain, run

```sh
xcodebuild -version
xcodebuild -showsdks
xcrun simctl list devices available
```

See [the milestone plan](ROADMAP.md), [architecture](ARCHITECTURE.md) and [test procedure](TESTING.md).
