import XCTest
import Capacitor
@testable import FileOpenerPlugin

final class FileOpenerTests: XCTestCase {
    func testPDFType() {
        XCTAssertEqual(MimeTypeConverter.mimeToUti("application/pdf"), "com.adobe.pdf")
        XCTAssertEqual(MimeTypeConverter.fileExtensionToUti("pdf"), "com.adobe.pdf")
    }

    func testPaths() {
        let path = "/tmp/Test 100% Документ.pdf"
        XCTAssertEqual(FileOpenerPlugin.localURL(path).path, path)
        XCTAssertEqual(FileOpenerPlugin.localURL(URL(fileURLWithPath: path).absoluteString).path, path)
    }

    func testAnchor() {
        let bounds = CGRect(x: 0, y: 0, width: 800, height: 600)
        XCTAssertEqual(FileOpenerPlugin.anchor(["x": 143, "y": 123.5], in: bounds),
                       CGRect(x: 143, y: 123.5, width: 1, height: 1))
        XCTAssertEqual(FileOpenerPlugin.anchor(nil, in: bounds).origin, CGPoint(x: 400, y: 300))
        XCTAssertEqual(FileOpenerPlugin.anchor(["x": -10, "y": 999], in: bounds).origin, CGPoint(x: 0, y: 599))
    }

    func testInvalidPaths() throws {
        for (path, code) in [("", "2"), ("/tmp/" + UUID().uuidString + ".pdf", "9")] {
            let rejected = expectation(description: code)
            let call = try XCTUnwrap(CAPPluginCall(callbackId: "1", methodName: "open", options: ["filePath": path],
                                                  success: { _, _ in XCTFail("Unexpected success") },
                                                  error: { error in
                XCTAssertEqual(error?.code, code)
                rejected.fulfill()
            }))
            FileOpenerPlugin().open(call)
            wait(for: [rejected], timeout: 1)
        }
    }
}
