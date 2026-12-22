/// Enum whose case is removed.
public enum Cases {
    /// Case that stays.
    case stays
}

/// Struct whose property is removed.
public struct Props {
    /// Property that stays.
    public var stays: Int = 0
    /// Creates it.
    public init() {}
}

/// Class whose methods are removed.
public class Methods {
    /// Creates it.
    public init() {}
    /// Method that stays.
    public func stays() {}
}

/// Protocol whose requirement is removed.
public protocol Reqs {
    /// Requirement that stays.
    func stays()
}

/// Struct whose initializer is removed.
public struct Inits {
    /// Creates it.
    public init() {}
}

/// Struct whose subscript is removed.
public struct Subs {
    /// Creates it.
    public init() {}
}

/// Struct whose operator is removed.
public struct Vec {
    /// Creates it.
    public init() {}
}

/// Function that is renamed.
public func newName() {}
