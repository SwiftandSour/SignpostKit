//
//  OSSignpostMeasureMemberAttributeMacro.swift
//  SignpostMacros
//
//  Created by Szymon Szysz on 13/01/2026.
//

import SwiftSyntax
import SwiftSyntaxBuilder
import SwiftSyntaxMacros

public struct OSSignpostMeasureMemberAttributeMacro: MemberAttributeMacro {

    public static func expansion(
        of node: AttributeSyntax,
        attachedTo declaration: some DeclGroupSyntax,
        providingAttributesFor member: some DeclSyntaxProtocol,
        in context: some MacroExpansionContext
    ) throws -> [AttributeSyntax] {

        // Only apply to functions
        guard let funcDecl = member.as(FunctionDeclSyntax.self) else { return [] }

        // Skip initializers/deinitializers if you want; comment out if you do want them.
        if funcDecl.name.text == "init" { return [] }

        // If function is explicitly ignored, do nothing.
        if hasAttribute(named: "OSSignpostIgnore", on: funcDecl.attributes) { return [] }

        // If already annotated with @Signposted, don't add again.
        if hasAttribute(named: "Signposted", on: funcDecl.attributes) { return [] }

        // Add @Signposted() to this function.
        return [
            AttributeSyntax(attributeName: IdentifierTypeSyntax(name: .identifier("Signposted")))
        ]
    }

    private static func hasAttribute(named name: String, on attrs: AttributeListSyntax?) -> Bool {
        guard let attrs else { return false }
        for a in attrs {
            guard let attr = a.as(AttributeSyntax.self) else { continue }
            if attr.attributeName.trimmedDescription == name { return true }
        }
        return false
    }
}

