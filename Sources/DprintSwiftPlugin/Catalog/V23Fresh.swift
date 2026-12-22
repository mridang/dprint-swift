/// Function that gains a generic parameter.
public func v23Gen<T>(_ a: T) {}

/// Struct that gains a generic parameter.
public struct V23Box<T> {
    /// Creates it.
    public init() {}
}

/// Struct whose generic parameter gains a constraint.
public struct V23Tight<T> {
    /// Creates it.
    public init() {}
}

/// Struct with a subscript.
public struct V23Sub {
    /// Creates it.
    public init() {}
    /// Reads by index.
    public subscript(_ i: Int) -> Int { i }
}

/// Struct that loses a conformance.
public struct V23Loses: Hashable {
    /// Creates it.
    public init() {}
}

/// Struct that is renamed.
public struct V23Orig {
    /// Creates it.
    public init() {}
}

/// Struct that moves into a namespace.
public struct V23Moves {
    /// Creates it.
    public init() {}
}

/// Enum whose associated values are reordered.
public enum V23Assoc {
    /// The case.
    case value(String, Int)
}

/// Protocol that gains a refinement.
public protocol V23Proto: Sendable {
    /// Requirement.
    func req()
}

/// Struct whose method becomes mutating.
public struct V23Mut {
    /// Creates it.
    public init() {}
    /// Acts.
    public mutating func act() {}
}

/// Struct whose initializer becomes failable.
public struct V23Fail {
    /// Creates it.
    public init?() {}
}

/// Struct whose initializer starts to throw.
public struct V23Throw {
    /// Creates it.
    public init() throws {}
}

/// Protocol whose associated type is renamed.
public protocol V23Assoc2 {
    /// The element.
    associatedtype Item
}

/// Holder of the moved function.
public struct V23Holder {
    /// Function that moved into a type.
    public static func v23Free() {}
}
