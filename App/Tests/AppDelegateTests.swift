import XCTest
@testable import App

@objc(App__AppDelegateTests)
class AppDelegateTests: XCTestCase {
    func testHello() {
        _ = AppDelegate()

        XCTAssert(true)
    }
}
