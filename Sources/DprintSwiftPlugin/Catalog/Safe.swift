/// Function that is unchanged.
public func anchor() {}

/// Function that is unchanged and is moved later.
public func s2Moved() {}

/// Struct that stays and gains a method.
public struct SafeStruct {
    /// Creates it.
    public init() {}
}

/// Class that gains a property.
public class SafeClass {
    /// Creates it.
    public init() {}
}

/// Protocol that gains a defaulted requirement.
public protocol SafeProtocol {}

/// Struct that gains a conformance.
public struct SafeConform {
    /// Creates it.
    public init() {}
}

/// Struct whose method stops being mutating.
public struct SafeMutating {
    /// Creates it.
    public init() {}
    /// Method.
    public mutating func m() {}
}

/// Function that stops throwing.
public func safeThrows() throws {}

/// Function whose doc changes.
public func safeDoc() {}

/// Function whose parameter name changes.
public func safeRename(_ a: Int) {}

/// Struct whose constant becomes variable.
public struct SafeLet {
    /// Creates it.
    public init() {}
    /// The value.
    public let value: Int = 0
}

/// Function that gains a default.
public func safeDefault(a: Int) {}

/// Function that is deprecated.
public func safeDeprecated() {}

/// Class that stops being final.
public final class SafeFinal {
    /// Creates it.
    public init() {}
}

/// Class that becomes open.
public class SafeOpen {
    /// Creates it.
    public init() {}
}

/// Function whose constraint loosens.
public func safeLoose<T: Equatable>(_ a: T) {}

/// Struct that gains an initializer.
public struct SafeInit {
    /// Creates it.
    public init() {}
}
