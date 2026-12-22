/// Widget that gains members.
public struct S2Widget {
    /// Creates it.
    public init() {}
    /// Existing method.
    public func existing() {}
}

/// Function that gains an overload next to it.
public func s2Over(_ a: Int) {}

/// Function whose return type narrows from Any.
public func s2Narrow() -> Any { 1 }

/// Protocol used by the narrowing return.
public protocol S2Shape {}

/// Circle shape.
public struct S2Circle: S2Shape {
    /// Creates it.
    public init() {}
}

/// Function whose return narrows from an existential.
public func s2NarrowShape() -> any S2Shape { S2Circle() }

/// Function that takes an array and widens to a sequence.
public func s2Widen(_ a: [Int]) {}

/// Enum whose case order changes.
public enum S2Reorder {
    /// The a.
    case a
    /// The b.
    case b
}

/// Protocol that gains an associated type with a default.
public protocol S2AssocDefault {}

/// Protocol with a requirement that gets a default.
public protocol S2NeedsDefault {
    /// Requirement.
    func need()
}

/// Function whose body changes.
public func s2Body() -> Int { 1 }

/// Function whose default value changes.
public func s2DefaultValue(a: Int = 1) {}

/// Function that becomes discardable.
public func s2Discardable() -> Int { 1 }

/// Function that loses main actor isolation.
@MainActor
public func s2MainActorRemoved() {}

/// Function whose closure stops being escaping.
public func s2EscapingRemoved(_ f: @escaping () -> Void) {}

/// Function that loses its where clause.
public func s2WhereLoose<T>(_ a: T) where T: Hashable {}

/// Function whose generic parameter is renamed.
public func s2GenericRename<T>(_ a: T) {}

/// Function that loses a constraint on a second parameter.
public func s2Two<A: Hashable, B: Equatable>(_ a: A, _ b: B) {}

/// Struct whose stored property becomes computed.
public struct S2Stored {
    /// Creates it.
    public init() {}
    /// The value.
    public var value: Int = 0
}

/// Struct whose read-only property gains a setter.
public struct S2Setter {
    /// Creates it.
    public init() {}
    /// The value.
    public var value: Int { 0 }
}

/// Struct that gains Sendable and Hashable.
public struct S2Conform {
    /// Creates it.
    public init() {}
}

/// Class with a method that loses final.
open class S2NotFinal {
    /// Creates it.
    public init() {}
    /// The method.
    public final func m() {}
}

/// Class whose static method becomes a class method.
open class S2StaticToClass {
    /// Creates it.
    public init() {}
    /// The method.
    public static func m() {}
}

/// Function that becomes typed throws.
public func s2TypedThrows() throws {}

/// Function that is unchanged and is moved later.
public func s2Moved() {}

/// Struct whose internal helper is renamed.
public struct S2Private {
    /// Creates it.
    public init() {}
    private func hidden() {}
    internal func inner() {}
    /// The method.
    public func shown() { hidden(); inner() }
}

/// Function in the package access level that becomes public.
package func s2PackageToPublic() {}

func s2InternalToPublic() {}

/// Function whose docs only change.
///
/// Old text.
public func s2Docs() {}

/// First function of a pair that swaps order.
public func s2First() {}

/// Second function of a pair that swaps order.
public func s2Second() {}

/// Struct whose initializer gains a default.
public struct S2InitDefault {
    /// Creates it.
    public init(a: Int) {}
}

/// Class that gains a convenience initializer.
public class S2Convenience {
    /// Creates it.
    public init() {}
}

/// Function that is deprecated with a rename hint.
public func s2OldName() {}

/// Type that is deprecated.
public struct S2OldType {
    /// Creates it.
    public init() {}
}

/// Struct that gains a new nested type.
public struct S2Nested {
    /// Creates it.
    public init() {}
}

/// Struct that gains a subscript.
public struct S2Sub {
    /// Creates it.
    public init() {}
}

/// Struct that gains a static property.
public struct S2Static {
    /// Creates it.
    public init() {}
}

/// Extension target that gains a method.
public struct S2Ext {
    /// Creates it.
    public init() {}
}

/// Generic struct whose parameter is renamed.
public struct S2Gen<Element> {
    /// Creates it.
    public init() {}
    /// Returns an element.
    public func get(_ e: Element) -> Element { e }
}
