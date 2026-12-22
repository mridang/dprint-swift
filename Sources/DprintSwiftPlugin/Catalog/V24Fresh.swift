/// Enum whose case gains an associated value.
public enum V24Payload {
    /// The case.
    case a(Int)
}

/// Struct whose initializer becomes failable.
public struct V24Fail {
    /// Creates it.
    public init?() {}
}

/// Struct whose subscript parameter changes.
public struct V24Sub {
    /// Creates it.
    public init() {}
    /// Reads an element.
    public subscript(i: String) -> Int { 0 }
}

/// Function whose result tuple gains an element.
public func v24Tuple() -> (Int, Int, Int) { (1, 2, 3) }

/// Enum whose raw type changes.
public enum V24Raw: String {
    /// The case.
    case a = "a"
}

/// Enum whose implicit raw values shift.
public enum V24Shift: Int {
    /// The first case.
    case a
    /// The inserted case.
    case x
    /// The second case.
    case b
}

/// Struct that gains a generic parameter.
public struct V24Gp<T> {
    /// Creates it.
    public init() {}
}

/// Function whose optional parameter becomes required.
public func v24Opt(_ a: Int) {}

/// Function whose result tuple labels change.
public func v24Labels() -> (x: Int, y: Int) { (x: 1, y: 2) }

/// Function whose closure parameter stops throwing.
public func v24Throws(_ f: () -> Void) {}
