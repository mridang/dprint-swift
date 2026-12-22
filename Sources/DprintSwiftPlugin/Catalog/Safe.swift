/// Struct that is new.
public struct NewStruct {
    /// Creates it.
    public init() {}
}

/// Class that is new.
public class NewClass {
    /// Creates it.
    public init() {}
}

/// Protocol that is new.
public protocol NewProtocol {}

/// Function that is unchanged.
public func anchor() {}

/// Function that is new.
public func added() {}

/// Struct that stays and gains a method.
public struct SafeStruct {
    /// Creates it.
    public init() {}
    /// New method.
    public func added() {}
}

/// Class that gains a property.
public class SafeClass {
    /// Creates it.
    public init() {}
    /// New property.
    public var added: Int = 0
}

/// Protocol that gains a defaulted requirement.
public protocol SafeProtocol {
    /// New requirement.
    func added()
}

extension SafeProtocol {
    /// Default implementation.
    public func added() {}
}

/// Struct that gains a conformance.
public struct SafeConform: Equatable {
    /// Creates it.
    public init() {}
}

/// Struct whose method stops being mutating.
public struct SafeMutating {
    /// Creates it.
    public init() {}
    /// Method.
    public func m() {}
}

/// Function that stops throwing.
public func safeThrows() {}

/// Function whose doc has new words.
public func safeDoc() {}

/// Function whose parameter name changes.
public func safeRename(_ b: Int) {}

/// Struct whose constant becomes variable.
public struct SafeLet {
    /// Creates it.
    public init() {}
    /// The value.
    public var value: Int = 0
}

/// Function that gains a default.
public func safeDefault(a: Int = 1) {}

/// Function that is deprecated.
@available(*, deprecated, message: "Use something else.")
public func safeDeprecated() {}

/// Class that stops being final.
public class SafeFinal {
    /// Creates it.
    public init() {}
}

/// Class that becomes open.
open class SafeOpen {
    /// Creates it.
    public init() {}
}

/// Function whose constraint loosens.
public func safeLoose<T>(_ a: T) {}

/// Struct that gains an initializer.
public struct SafeInit {
    /// Creates it.
    public init() {}
    /// New initializer.
    public init(value: Int) {}
}
