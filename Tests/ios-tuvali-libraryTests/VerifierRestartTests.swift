import XCTest
@testable import ios_tuvali_library

final class VerifierRestartTests: XCTestCase {
    private var events: [Event] = []

    override func setUp() {
        super.setUp()
        EventEmitter.sharedInstance.removeListeners()
        EventEmitter.sharedInstance.addListener { [weak self] event in self?.events.append(event) }
    }

    override func tearDown() {
        EventEmitter.sharedInstance.removeListeners()
        super.tearDown()
    }

    func testStartingANewAdvertisementDoesNotReportADisconnect() {
        let verifier = Verifier()
        _ = verifier.startAdvertisement("first")
        events.removeAll()

        _ = verifier.startAdvertisement("second")

        XCTAssertFalse(events.contains { $0 is DisconnectedEvent })
    }

    func testDisconnectStillReportsADisconnect() {
        let verifier = Verifier()
        _ = verifier.startAdvertisement("first")
        events.removeAll()

        verifier.disconnect()

        XCTAssertTrue(events.contains { $0 is DisconnectedEvent })
    }
}
