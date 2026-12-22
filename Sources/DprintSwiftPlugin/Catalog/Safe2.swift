/// Widget that gains members.
public struct S2Widget {
    /// Creates it.
    public init() {}
    /// Existing method.
    public func existing() {}
    /// New method.
    public func fresh() {}
}

/// New constant.
public let s2NewConst = 1

/// New alias.
public typealias S2NewAlias = Int

/// New enum.
public enum S2NewEnum {
    /// The a.
    case a
}

/// New actor.
public actor S2NewActor {
    /// Creates it.
    public init() {}
}

/// New operator.
infix operator **

/// New operator function.
public func ** (a: Int, b: Int) -> Int { a }

/// Function that gains an overload next to it.
public func s2Over(_ a: Int) {}

/// New overload.
public func s2Over(_ a: String) {}

/// Function whose return type narrows from Any.
public func s2Narrow() -> Int { 1 }

/// Protocol used by the narrowing return.
public protocol S2Shape {}

/// Circle shape.
public struct S2Circle: S2Shape {
    /// Creates it.
    public init() {}
}

/// Function whose return narrows from an existential.
public func s2NarrowShape() -> S2Circle { S2Circle() }

/// Function that takes an array and widens to a sequence.
public func s2Widen(_ a: some Sequence<Int>) {}

/// Enum whose case order changes.
public enum S2Reorder {
    /// The b.
    case b
    /// The a.
    case a
}

/// Protocol that gains an associated type with a default.
public protocol S2AssocDefault {
    /// New type.
    associatedtype Item = Int
}

/// Protocol with a requirement that gets a default.
public protocol S2NeedsDefault {
    /// Requirement.
    func need()
}

extension S2NeedsDefault {
    /// Default.
    public func need() {}
}

/// Function whose body changes.
public func s2Body() -> Int { 2 + 3 }

/// Function whose default value changes.
public func s2DefaultValue(a: Int = 2) {}

/// Function that becomes discardable.
@discardableResult
public func s2Discardable() -> Int { 1 }

/// Function that loses main actor isolation.
public func s2MainActorRemoved() {}

/// Function whose closure stops being escaping.
public func s2EscapingRemoved(_ f: () -> Void) {}

/// Function that loses its where clause.
public func s2WhereLoose<T>(_ a: T) {}

/// Function whose generic parameter is renamed.
public func s2GenericRename<Value>(_ a: Value) {}

/// Function that loses a constraint on a second parameter.
public func s2Two<A: Hashable, B>(_ a: A, _ b: B) {}

/// Struct whose stored property becomes computed.
public struct S2Stored {
    /// Creates it.
    public init() {}
    /// The value.
    public var value: Int { get { 0 } set {} }
}

/// Struct whose read-only property gains a setter.
public struct S2Setter {
    /// Creates it.
    public init() {}
    /// The value.
    public var value: Int { get { 0 } set {} }
}

/// Struct that gains Sendable and Hashable.
public struct S2Conform: Sendable, Hashable {
    /// Creates it.
    public init() {}
}

/// Class with a method that loses final.
open class S2NotFinal {
    /// Creates it.
    public init() {}
    /// The method.
    public func m() {}
}

/// Class whose static method becomes a class method.
open class S2StaticToClass {
    /// Creates it.
    public init() {}
    /// The method.
    public class func m() {}
}

/// Function that becomes typed throws.
public func s2TypedThrows() throws(S2Err) {}

/// Error.
public enum S2Err: Error {
    /// The a.
    case a
}

/// Struct whose internal helper is renamed.
public struct S2Private {
    /// Creates it.
    public init() {}
    private func hidden2() {}
    internal func inner2() {}
    /// The method.
    public func shown() { hidden2(); inner2() }
}

/// Function in the package access level that becomes public.
public func s2PackageToPublic() {}

/// Now public.
public func s2InternalToPublic() {}

/// Function whose docs only change.
///
/// New text with more detail.
///
/// - Parameter none: Nothing.
public func s2Docs() {}

/// Second function of a pair that swaps order.
public func s2Second() {}

/// First function of a pair that swaps order.
public func s2First() {}

/// Struct whose initializer gains a default.
public struct S2InitDefault {
    /// Creates it.
    public init(a: Int = 0) {}
}

/// Class that gains a convenience initializer.
public class S2Convenience {
    /// Creates it.
    public init() {}
    /// Creates it with a value.
    public convenience init(value: Int) { self.init() }
}

/// Function that is deprecated with a rename hint.
@available(*, deprecated, renamed: "s2Body")
public func s2OldName() {}

/// Type that is deprecated.
@available(*, deprecated, message: "Use S2Widget.")
public struct S2OldType {
    /// Creates it.
    public init() {}
}

/// Struct that gains a new nested type.
public struct S2Nested {
    /// Creates it.
    public init() {}
    /// Nested type.
    public struct Child {
        /// Creates it.
        public init() {}
    }
}

/// Struct that gains a subscript.
public struct S2Sub {
    /// Creates it.
    public init() {}
    /// Subscript.
    public subscript(i: Int) -> Int { i }
}

/// Struct that gains a static property.
public struct S2Static {
    /// Creates it.
    public init() {}
    /// Static value.
    public static let shared = 1
}

/// Extension target that gains a method.
public struct S2Ext {
    /// Creates it.
    public init() {}
}

extension S2Ext {
    /// New method.
    public func added() {}
}

/// Generic struct whose parameter is renamed.
public struct S2Gen<Item> {
    /// Creates it.
    public init() {}
    /// Returns an element.
    public func get(_ e: Item) -> Item { e }
}
