import SwiftSyntax
import SwiftSyntaxBuilder
import SwiftSyntaxMacros
import SwiftSyntaxMacrosTestSupport
import XCTest

// Macro implementations build for the host, so the corresponding module is not available when cross-compiling. Cross-compiled tests may still make use of the macro itself in end-to-end tests.
#if canImport(MetaCasedMacros)
@testable import MetaCasedMacros

let testMacros: [String: Macro.Type] = [
    "MetaCased": MetaCasedMacro.self,
]
#endif

final class MetaCasedTests: XCTestCase {
    
    override func setUp() async throws {
#if !canImport(MetaCasedMacros)
        throw XCTSkip("macros are only supported when running tests for the host platform")
#endif
    }
    
    func testMacro() throws {
#if canImport(MetaCasedMacros)
        assertMacroExpansion(
            """
            @MetaCased
            enum Test {
                case one, two
                case three(Int)
            }
            """,
            expandedSource: """
            enum Test {
                case one, two
                case three(Int)
            
                enum Kind {
                    case one
                    case two
                    case three
                }
            
                var kind: Kind {
                    switch self {
                    case .one:
                        .one
                    case .two:
                        .two
                    case .three:
                        .three
                    }
                }
            }
            """,
            macros: testMacros
        )
#endif
    }
    
    func testEmptyMacro() throws {
#if canImport(MetaCasedMacros)
        assertMacroExpansion(
            """
            @MetaCased
            enum Test {
            }
            """,
            expandedSource: """
                 enum Test {

                     enum Kind {
                         }

                     var kind: Kind {
                         switch self {
                         }
                     }
                 }
                 """,
            macros: testMacros)
#endif
    }
    
    func testInvalidMacro() throws {
#if canImport(MetaCasedMacros)
        assertMacroExpansion(
            """
            @MetaCased
            struct Test {
            }
            """,
            expandedSource: """
            struct Test {
            }
            """,
            diagnostics: [
                DiagnosticSpec(
                    message: "@MetaCased can only be applied to an enum",
                    line: 1,
                    column: 1
                )
            ],
            macros: [
                "MetaCased": MetaCasedMacro.self
            ]
        )
#endif
    }
}
