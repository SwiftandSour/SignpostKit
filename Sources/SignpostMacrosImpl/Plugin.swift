//
//  Plugin.swift
//  SignpostMacros
//
//  Created by Szymon Szysz on 13/01/2026.
//

import SwiftCompilerPlugin
import SwiftSyntaxMacros

@main
struct SignpostMacrosPlugin: CompilerPlugin {
    let providingMacros: [Macro.Type] = [
        MeasureMacro.self,
        SignpostedBodyMacro.self,
        OSSignpostMeasureMemberAttributeMacro.self,
        OSSignpostIgnorePeerMacro.self
    ]
}
