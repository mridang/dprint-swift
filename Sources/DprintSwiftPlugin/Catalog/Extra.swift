/// Function that stops being public.
public func toPackage() {}

/// Actor that becomes a class.
public actor ActorToClass {
    /// Creates it.
    public init() {}
}

/// Struct that loses Sendable.
public struct SendableRemoved: Sendable {
    /// Creates it.
    public init() {}
}

/// Error type.
public enum MyError: Error {
    /// The a.
    case a
}

/// Other error type.
public enum OtherError: Error {
    /// The a.
    case a
}

/// Function whose typed throws changes.
public func typedThrows() throws(MyError) {}

/// Protocol used by the opaque return.
public protocol Shape {}

/// Concrete shape.
public struct Circle: Shape {
    /// Creates it.
    public init() {}
}

/// Function whose opaque return becomes concrete.
public func opaque() -> some Shape { Circle() }

/// Property wrapper.
@propertyWrapper
public struct Wrapped {
    /// The value.
    public var wrappedValue: Int
    /// Creates it.
    public init(wrappedValue: Int) { self.wrappedValue = wrappedValue }
}

/// Struct whose property wrapper is removed.
public struct UsesWrapper {
    /// Creates it.
    public init() {}
    /// The wrapped property.
    @Wrapped public var value: Int = 0
}

/// Operator that is removed.
infix operator +++

/// Outer type whose nested type is removed.
public struct Outer {
    /// Creates it.
    public init() {}
    /// Nested type that is removed.
    public struct Inner {
        /// Creates it.
        public init() {}
    }
}

/// Protocol whose associated type gains a constraint.
public protocol Container {
    /// The item.
    associatedtype Item
}

/// Struct whose subscript loses its setter.
public struct SubSet {
    /// Creates it.
    public init() {}
    /// Subscript.
    public subscript(index: Int) -> Int {
        get { index }
        set {}
    }
}

/// Enum that becomes indirect.
public enum IndirectAdded {
    /// The a.
    case a
}

extension Int {
    /// Extension on a standard type that is removed.
    public var doubled: Int { self * 2 }
}

/// Protocol whose extension method is removed.
public protocol Extended {}

extension Extended {
    /// Extension method that is removed.
    public func helper() {}
}

/// Struct whose conformance in an extension is removed.
public struct ExtConform {
    /// Creates it.
    public init() {}
}

extension ExtConform: CustomStringConvertible {
    /// The description.
    public var description: String { "" }
}

/// Struct whose availability tightens.
public struct Availability {
    /// Creates it.
    public init() {}
}

/// Class whose designated init becomes convenience.
open class InitKind {
    /// Creates it.
    public init() {}
}

/// Function with an existential parameter that becomes generic.
public func existential(_ a: any Shape) {}
