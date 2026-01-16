import XCTest
@testable import Framework2

@objc(Framework2__Framework2Tests)
class Framework2Tests: XCTestCase {
    func testHello2() {
        _ = Framework2File()

        XCTAssert(true)
    }
}
