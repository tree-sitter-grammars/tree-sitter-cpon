import XCTest
import SwiftTreeSitter
import TreeSitterCpon

final class TreeSitterCponTests: XCTestCase {
    func testCanLoadGrammar() throws {
        let parser = Parser()
        let language = Language(language: tree_sitter_cpon())
        XCTAssertNoThrow(try parser.setLanguage(language),
                         "Error loading ChainPack Object Notation (CPON) grammar for tree-sitter grammar")
    }
}
