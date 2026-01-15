//
//  SignpostedBodyMacro.swift
//  SignpostMacros
//
//  Created by Szymon Szysz on 13/01/2026.
//
import SwiftSyntax
import SwiftSyntaxBuilder
import SwiftSyntaxMacros

public struct SignpostedBodyMacro: BodyMacro {

    public static func expansion(
        of node: AttributeSyntax,
        providingBodyFor declaration: some DeclSyntaxProtocol & WithOptionalCodeBlockSyntax,
        in context: some MacroExpansionContext
    ) throws -> [CodeBlockItemSyntax] {

        // We only know how to name functions nicely if it's a FunctionDecl.
        let funcDecl = declaration.as(FunctionDeclSyntax.self)

        // Get original body statements (if any)
        guard let originalBody = declaration.body else {
            return [] // nothing to wrap
        }

        // Determine signpost name
        let defaultName = funcDecl?.name.text ?? "Signposted"

        // @Signposted("Custom") uses first argument expression
        let chosenNameExpr: ExprSyntax = {
            if let args = node.arguments?.as(LabeledExprListSyntax.self),
               let first = args.first {
                return first.expression
            } else {
                // Default: "functionName"
                return ExprSyntax(StringLiteralExprSyntax(content: defaultName))
            }
        }()

        let spVar = "__spState"

        // NOTE: This assumes you have:
        // Signpost.shared.begin(_: StaticString) -> OSSignpostIntervalState
        // Signpost.shared.end(_: StaticString, _: OSSignpostIntervalState)
        //
        // For StaticString, the name must be a literal at compile time.
        // So @Signposted("Custom") is OK, but @Signposted(someVar) will not typecheck.

        var newItems: [CodeBlockItemSyntax] = []

        newItems.append(
            CodeBlockItemSyntax(item: .stmt("""
            let \(raw: spVar) = Signpost.shared.begin(\(chosenNameExpr))
            """))
        )

        newItems.append(
            CodeBlockItemSyntax(item: .stmt("""
            defer { Signpost.shared.end(\(chosenNameExpr), \(raw: spVar)) }
            """))
        )

        // Keep original function body exactly as-is
        newItems.append(contentsOf: originalBody.statements)

        return newItems
    }
}
