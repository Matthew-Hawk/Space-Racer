import XCTest

final class FlightTests: XCTestCase {
    func testLaunchSteerScoreAndResume() {
        let app = XCUIApplication()
        app.launch()
        app.buttons["START RUN"].tap()
        let touch = app.coordinate(withNormalizedOffset: CGVector(dx: 0.54, dy: 0.78))
        touch.press(forDuration: 0.1, thenDragTo: app.coordinate(withNormalizedOffset: CGVector(dx: 0.50, dy: 0.78)))
        let scored = NSPredicate(format: "label MATCHES %@", "0*[1-9][0-9]{2,}")
        XCTAssertTrue(app.staticTexts.matching(scored).firstMatch.waitForExistence(timeout: 25))
        app.buttons["Pause"].tap()
        XCTAssertTrue(app.buttons["RESUME"].exists)
        app.buttons["RESUME"].tap()
        XCUIDevice.shared.press(.home)
        app.activate()
        XCTAssertTrue(app.buttons["RESUME"].waitForExistence(timeout: 5))
        app.buttons["RESUME"].tap()
        XCTAssertTrue(app.buttons["Pause"].exists)
    }
}
