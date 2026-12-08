import XCTest
@testable import SpaceRacer

final class GameSessionTests: XCTestCase {
    func testScoutScoresOnceAndRetiredScoutEarnsNothing() {
        var run = GameSession()
        run.start()
        let a = UUID(), b = UUID()
        run.register(a)
        run.register(b)
        run.destroy(a)
        run.destroy(a)
        run.retire(b)
        run.destroy(b)
        XCTAssertEqual(run.score, 100)
    }

    func testPauseFreezesDamageProtection() {
        var run = GameSession()
        run.start()
        run.hit()
        run.hit()
        XCTAssertEqual(run.hull, 2)
        run.pause()
        run.advance(20)
        run.hit()
        XCTAssertEqual(run.protection, Balance.protection)
        run.resume()
        run.advance(Balance.protection)
        run.hit()
        XCTAssertEqual(run.hull, 1)
    }

    func testLossAndRestartDiscardPreviousRun() {
        var run = GameSession()
        run.start()
        let id = UUID(), survivor = UUID()
        run.register(id)
        run.destroy(id)
        run.register(survivor)
        for _ in 0..<4 { run.advance(2); run.hit() }
        XCTAssertEqual(run.phase, .lost)
        XCTAssertEqual(run.hull, 0)
        run.destroy(survivor)
        XCTAssertEqual(run.score, 100)
        run.start()
        run.destroy(survivor)
        XCTAssertEqual(run.phase, .playing)
        XCTAssertEqual(run.hull, 3)
        XCTAssertEqual(run.score, 0)
        XCTAssertEqual(run.protection, 0)
    }
}
