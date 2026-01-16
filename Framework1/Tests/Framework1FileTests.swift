import XCTest
@testable import Framework1

// @objc(Framework1__Framework1Tests)
class Framework1Tests: XCTestCase {
    func testHello1() {
        let sut = Framework1File()

        XCTAssertEqual("Framework1File.hello()", sut.hello())
    }
}
