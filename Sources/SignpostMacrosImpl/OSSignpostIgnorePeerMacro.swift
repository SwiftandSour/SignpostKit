//
//  OSSignpostIgnorePeerMacro.swift
//  SignpostMacros
//
//  Created by Szymon Szysz on 13/01/2026.
//

import SwiftSyntax
import SwiftSyntaxMacros

public struct OSSignpostIgnorePeerMacro: PeerMacro {
    public static func expansion(
        of node: AttributeSyntax,
        providingPeersOf declaration: some DeclSyntaxProtocol,
        in context: some MacroExpansionContext
    ) throws -> [DeclSyntax] {
        // Intentionally generates nothing. This macro exists only as a marker attribute.
        return []
    }
}
