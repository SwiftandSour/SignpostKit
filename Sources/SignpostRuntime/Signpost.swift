//
//  Signpost.swift
//  SignpostKit
//
//  Created by Szymon Szysz on 15/01/2026.
//

import Foundation
import OSLog

final public class Signpost {

    @MainActor public static let shared = Signpost()

    private let signposter: OSSignposter

    init(subsystem: String = Bundle.main.bundleIdentifier ?? "Signpost",
         category: String = "Performance") {
        self.signposter = OSSignposter(subsystem: subsystem, category: category)
    }

    // MARK: - Interval signposts

    @discardableResult
    public func begin(_ name: StaticString,
               id: OSSignpostID = .exclusive) -> OSSignpostIntervalState {
        signposter.beginInterval(name, id: id)
    }

    public func end(_ name: StaticString,
             _ state: OSSignpostIntervalState) {
        signposter.endInterval(name, state)
    }

    @discardableResult
    public func measure<T>(_ name: StaticString,
                    id: OSSignpostID = .exclusive,
                    _ work: () throws -> T) rethrows -> T {
        let state = signposter.beginInterval(name, id: id)
        defer { signposter.endInterval(name, state) }
        return try work()
    }

    // MARK: - Instant events

    public func event(_ name: StaticString,
               id: OSSignpostID = .exclusive) {
        signposter.emitEvent(name, id: id)
    }
}
