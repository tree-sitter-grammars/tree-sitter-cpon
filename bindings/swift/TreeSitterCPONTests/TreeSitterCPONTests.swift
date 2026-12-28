import XCTest
import SwiftTreeSitter
import TreeSitterCPON

final class TreeSitterCPONTests: XCTestCase {
    func testCanLoadGrammar() throws {
        let parser = Parser()
        let language = Language(language: tree_sitter_cpon())
        XCTAssertNoThrow(try parser.setLanguage(language),
                         "Error loading ChainPack Object Notation (CPON) grammar")
    }
}
