import Foundation

enum Balance {
    static let hull = 3
    static let scoutScore: Int64 = 100
    static let protection = 1.25
    static let shotInterval = 0.30
    static let formationInterval = 1.65
    static let shotSpeed: CGFloat = 570
    static let scoutSpeed: CGFloat = 145
    static let sensitivity: CGFloat = 1.15
}

struct GameSession {
    enum Phase { case ready, playing, paused, lost }
    private(set) var phase = Phase.ready
    private(set) var hull = Balance.hull
    private(set) var score: Int64 = 0
    private(set) var protection = 0.0
    private var activeScouts = Set<UUID>()

    mutating func start() { self = GameSession(); phase = .playing }
    mutating func pause() { if phase == .playing { phase = .paused } }
    mutating func resume() { if phase == .paused { phase = .playing } }
    mutating func advance(_ delta: Double) {
        if phase == .playing { protection = max(0, protection - delta) }
    }
    mutating func register(_ id: UUID) { activeScouts.insert(id) }
    mutating func retire(_ id: UUID) { activeScouts.remove(id) }
    mutating func destroy(_ id: UUID) {
        guard phase == .playing, activeScouts.remove(id) != nil else { return }
        score += Balance.scoutScore
    }
    mutating func hit() {
        guard phase == .playing, protection == 0 else { return }
        hull -= 1
        protection = Balance.protection
        if hull == 0 { phase = .lost }
    }
}
