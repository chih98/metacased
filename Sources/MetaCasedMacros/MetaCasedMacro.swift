import SwiftCompilerPlugin
import SwiftSyntax
import SwiftSyntaxBuilder
import SwiftSyntaxMacros
import SwiftDiagnostics

public struct MetaCasedMacro: MemberMacro {
    public static func expansion(of node: AttributeSyntax, providingMembersOf declaration: some DeclGroupSyntax, conformingTo protocols: [TypeSyntax], in context: some MacroExpansionContext) throws -> [DeclSyntax] {
        guard let enumDecl = declaration.as(EnumDeclSyntax.self) else {
            throw MetaCasedError.onlyApplicableToEnum
        }
        
        let names = enumDecl.memberBlock.members
            .compactMap { $0.decl.as(EnumCaseDeclSyntax.self) }
            .flatMap(\.elements)
            .map { $0.name.text }
        
        let enumValues = names.map { "case \($0)\n" }.joined()
        let kindValues = names.map { "case .\($0): .\($0)\n"}.joined()
        
        return [
            """
            enum Kind {
                \(raw: enumValues)}
            """,
            """
            var kind: Kind {
                switch self {
                \(raw: kindValues)}
            }
            """
        ]
    }
}

public enum MetaCasedError: Error, CustomStringConvertible {
    case onlyApplicableToEnum

    public var description: String {
        switch self {
        case .onlyApplicableToEnum: "@MetaCased can only be applied to an enum"
        }
    }
}

@main
struct MetaCasedPlugin: CompilerPlugin {
    let providingMacros: [Macro.Type] = [
        MetaCasedMacro.self,
    ]
}
