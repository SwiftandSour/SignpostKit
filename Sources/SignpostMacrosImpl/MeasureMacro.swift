//
//  MeasureMacro.swift
//  SignpostKit
//
//  Created by Szymon Szysz on 15/01/2026.
//

import SwiftSyntax
import SwiftSyntaxBuilder
import SwiftSyntaxMacros

public struct MeasureMacro: ExpressionMacro {
    public static func expansion(
        of node: some FreestandingMacroExpansionSyntax,
        in context: some MacroExpansionContext
    ) throws -> ExprSyntax {

        // Expected: #measure("Name") { ... }
        guard node.argumentList.count >= 2 else {
            throw MacroError.message(#"#measure requires: #measure("Name") { ... }"#)
        }

        let nameExpr = node.argumentList.first!.expression

        // Last argument should be a trailing closure; in syntax it appears as an expression as well.
        let bodyExpr = node.argumentList.last!.expression

        // Expand to: Signpost.shared.measure(<name>) { <body> }
        return """
        Signpost.shared.measure(\(nameExpr)) \(bodyExpr)
        """
    }
}

enum MacroError: Error, CustomStringConvertible {
    case message(String)
    var description: String {
        switch self { case .message(let m): return m }
    }
}
