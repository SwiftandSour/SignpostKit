//
//  OSSignpostMeasureMemberAttributeMacro.swift
//  SignpostMacros
//
//  Created by Szymon Szysz on 13/01/2026.
//

/// Apply to a *function* to wrap its body with Signpost begin/end.
@attached(body)
public macro Signposted(_ name: StaticString? = nil) =
    #externalMacro(module: "SignpostMacrosImpl", type: "SignpostedBodyMacro")

/// Apply to a *type* to automatically apply `@Signposted` to all methods.
@attached(memberAttribute)
public macro OSSignpostMeasure() =
    #externalMacro(module: "SignpostMacrosImpl", type: "OSSignpostMeasureMemberAttributeMacro")

/// Put this on a function to opt-out when the type is annotated with `@OSSignpostMeasure`.
@attached(peer)
public macro OSSignpostIgnore() =
    #externalMacro(module: "SignpostMacrosImpl", type: "OSSignpostIgnorePeerMacro")

@freestanding(expression)
public macro measure<T>(
    _ name: StaticString,
    _ body: () throws -> T
) -> T = #externalMacro(
    module: "SignpostMacrosImpl",
    type: "MeasureMacro"
)
