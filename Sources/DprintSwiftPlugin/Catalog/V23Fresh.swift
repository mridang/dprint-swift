/// Function that gains a generic parameter.
public func v23Gen<T, U>(_ a: T, _ b: U? = nil) {}

/// Struct that gains a generic parameter.
public struct V23Box<T, U> {
    /// Creates it.
    public init() {}
}

/// Struct whose generic parameter gains a constraint.
public struct V23Tight<T: Hashable> {
    /// Creates it.
    public init() {}
}

/// Struct with a subscript.
public struct V23Sub {
    /// Creates it.
    public init() {}
    /// Reads by index.
    subscript(_ i: Int) -> Int { i }
}

/// Struct that loses a conformance.
public struct V23Loses {
    /// Creates it.
    public init() {}
}

/// Struct that is renamed.
public struct V23Renamed {
    /// Creates it.
    public init() {}
}

/// Struct that moves into a namespace.
public enum V23Space {
    /// Struct that moves into a namespace.
    public struct V23Moves {
        /// Creates it.
        public init() {}
    }
}

/// Enum whose associated values are reordered.
public enum V23Assoc {
    /// The case.
    case value(Int, String)
}

/// Protocol that gains a refinement.
public protocol V23Proto {
    /// Requirement.
    func req()
}

/// Struct whose method becomes mutating.
public struct V23Mut {
    /// Creates it.
    public init() {}
    /// Acts.
    public func act() {}
}

/// Struct whose initializer becomes failable.
public struct V23Fail {
    /// Creates it.
    public init() {}
}

/// Struct whose initializer starts to throw.
public struct V23Throw {
    /// Creates it.
    public init() {}
}

/// Protocol whose associated type is renamed.
public protocol V23Assoc2 {
    /// The element.
    associatedtype Element
}

/// Function that moves into a type.
public func v23Free() {}

/// Holder of the moved function.
public struct V23Holder {}
