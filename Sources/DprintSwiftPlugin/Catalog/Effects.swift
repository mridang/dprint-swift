/// Function that starts to throw.
public func throwsAdded() {}

/// Function that stops throwing.
public func throwsRemoved() throws {}

/// Function that becomes async.
public func asyncAdded() {}

/// Function that stops being async.
public func asyncRemoved() async {}

/// Function that goes from rethrows to throws.
public func rethrowsToThrows(_ f: () throws -> Void) rethrows { try f() }

/// Struct that gains a generic parameter.
public struct Box1<T> {
    /// Creates it.
    public init() {}
}

/// Function whose generic parameter gains a constraint.
public func constrainTighter<T>(_ a: T) {}

/// Function whose generic parameter loses a constraint.
public func constrainLooser<T: Equatable>(_ a: T) {}

/// Function that gains a where clause.
public func whereAdded<T>(_ a: T) {}

/// Function whose closure becomes escaping.
public func escapingAdded(_ f: () -> Void) {}

/// Function that loses discardableResult.
@discardableResult
public func discardable() -> Int { 1 }

/// Function that becomes main-actor isolated.
public func mainActorAdded() {}

/// Function whose closure becomes Sendable.
public func sendableAdded(_ f: () -> Void) {}

/// Function whose parameter becomes inout.
public func inoutAdded(_ a: Int) {}
