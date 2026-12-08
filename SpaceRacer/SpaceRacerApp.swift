import SpriteKit
import SwiftUI

@main
struct SpaceRacerApp: App {
    var body: some Scene { WindowGroup { FlightDeck() } }
}

private final class Flight: ObservableObject {
    let scene = GameScene(size: CGSize(width: 390, height: 760))
    @Published var session = GameSession()
    init() {
        scene.scaleMode = .resizeFill
        scene.onChange = { [weak self] in self?.session = $0 }
    }
}

private struct FlightDeck: View {
    @StateObject private var flight = Flight()
    @Environment(\.scenePhase) private var lifecycle
    private let cyan = Color(red: 0.13, green: 0.90, blue: 1)

    var body: some View {
        ZStack {
            SpriteView(scene: flight.scene, preferredFramesPerSecond: 60)
                .ignoresSafeArea()
            switch flight.session.phase {
            case .playing:
                VStack {
                    HStack {
                        readout("1UP SCORE", String(format: "%06lld", flight.session.score))
                        Spacer()
                        readout("HULL", String(repeating: "▰", count: flight.session.hull))
                            .accessibilityLabel("Hull \(flight.session.hull) of 3")
                        Button(action: flight.scene.pauseRun) {
                            Image(systemName: "pause.fill").frame(width: 44, height: 44)
                        }.accessibilityLabel("Pause")
                    }
                    .padding(.horizontal, 18)
                    Spacer()
                }
            case .ready, .paused, .lost:
                VStack(alignment: .leading, spacing: 18) {
                    Rectangle().fill(cyan).frame(width: 52, height: 4)
                    Text(title).font(.system(size: 50, weight: .black, design: .rounded))
                        .italic().fixedSize(horizontal: false, vertical: true)
                    if flight.session.phase == .ready {
                        Text("Drag left or right to steer. Your ship fires automatically.")
                    } else {
                        readout("1UP SCORE", String(format: "%06lld", flight.session.score))
                    }
                    Button {
                        if flight.session.phase == .paused { flight.scene.resumeRun() }
                        else { flight.scene.start() }
                    } label: {
                        HStack { Text(action); Spacer(); Image(systemName: "arrow.right") }
                            .padding().background(cyan).foregroundStyle(.black)
                    }
                }
                .padding(24).background(Color(red: 0.025, green: 0.04, blue: 0.09))
                .overlay(Rectangle().stroke(cyan.opacity(0.45)))
                .padding(24)
            }
        }
        .font(.system(.body, design: .monospaced).weight(.semibold))
        .foregroundStyle(.white).preferredColorScheme(.dark)
        .onChange(of: lifecycle) { phase in
            if phase != .active, flight.session.phase == .playing { flight.scene.pauseRun() }
        }
    }

    private var title: String {
        switch flight.session.phase {
        case .ready: return "SPACE\nRACER"
        case .lost: return "SIGNAL\nLOST"
        default: return "PAUSED"
        }
    }
    private var action: String {
        switch flight.session.phase {
        case .ready: return "START RUN"
        case .lost: return "PLAY AGAIN"
        default: return "RESUME"
        }
    }
    private func readout(_ label: String, _ value: String) -> some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(label).font(.caption2).tracking(2).foregroundStyle(cyan)
            Text(value).font(.system(.title3, design: .monospaced).bold())
        }
    }
}
