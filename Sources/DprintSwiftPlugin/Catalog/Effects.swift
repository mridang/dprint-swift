/// Function that starts to throw.
public func throwsAdded() throws {}

/// Function that stops throwing.
public func throwsRemoved() {}

/// Function that becomes async.
public func asyncAdded() async {}

/// Function that stops being async.
public func asyncRemoved() {}

/// Function that goes from rethrows to throws.
public func rethrowsToThrows(_ f: () throws -> Void) throws { try f() }

/// Struct that gains a generic parameter.
public struct Box1<T, U> {
    /// Creates it.
    public init() {}
}

/// Function whose generic parameter gains a constraint.
public func constrainTighter<T: Equatable>(_ a: T) {}

/// Function whose generic parameter loses a constraint.
public func constrainLooser<T>(_ a: T) {}

/// Function that gains a where clause.
public func whereAdded<T>(_ a: T) where T: Hashable {}

/// Function whose closure becomes escaping.
public func escapingAdded(_ f: @escaping () -> Void) {}

/// Function that loses discardableResult.
public func discardable() -> Int { 1 }

/// Function that becomes main-actor isolated.
@MainActor
public func mainActorAdded() {}

/// Function whose closure becomes Sendable.
public func sendableAdded(_ f: @Sendable () -> Void) {}

/// Function whose parameter becomes inout.
public func inoutAdded(_ a: inout Int) {}
