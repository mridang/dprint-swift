/// Count alias.
public typealias Q3Count = Int

/// Box that gains members.
public struct Q3Box {
    /// Creates it.
    public init() {}
    /// The value.
    public var a: Int = 0
    /// New.
    public func third() {}
    /// The second member of a pair that swaps order.
    public func second() {}
    /// The first member of a pair that swaps order.
    public func first() {}
}

/// Utility enum that gains a static method.
public enum Q3Util {
    /// Existing.
    public static func old() {}
    /// New.
    public static func added() {}
}

/// Protocol that gains an extension method.
public protocol Q3Proto {
    /// Requirement.
    func req()
}

extension Q3Proto {
    /// Helper.
    public func helper() {}
}

/// Function that gains a defaulted parameter.
public func q3Def(a: Int, b: Int = 0) {}

/// Class that gains a stored property.
public class Q3Class {
    /// Creates it.
    public init() {}
    /// New.
    public var extra: Int = 0
}

/// Function that becomes public from internal.
public func q3Internal() {}

/// Struct that gains a conformance in an extension.
public struct Q3Eq {
    /// Creates it.
    public init() {}
}

extension Q3Eq: Equatable {}

/// Function whose constraint loosens.
public func q3Loose<T: Collection>(_ a: T) where T.Element: Equatable {}

/// Function whose internal parameter name changes.
public func q3Internal2(_ b: Int) -> Int { b }

/// Class that stops being final.
public class Q3Final {
    /// Creates it.
    public init() {}
}

/// Struct whose let becomes var.
public struct Q3LetVar {
    /// Creates it.
    public init() {}
    /// The value.
    public var value: Int = 0
}

/// Function with a comment-only change.
public func q3Comment() -> Int {
    // Explained.
    1
}

/// Struct that gains a failable initializer.
public struct Q3Failable {
    /// Creates it.
    public init() {}
    /// Creates it from text.
    public init?(text: String) { nil }
}

/// Enum that gains a static var.
public enum Q3Static {
    /// The a.
    case a
    /// Default.
    public static var standard: Q3Static { .a }
}

/// Generic struct that gains a generic method.
public struct Q3Gen<T> {
    /// Creates it.
    public init() {}
    /// Maps it.
    public func map<U>(_ f: (T) -> U) {}
}

/// Class that gains a subscript.
public class Q3Sub {
    /// Creates it.
    public init() {}
    /// Reads it.
    public subscript(i: Int) -> Int { i }
}

/// Function that spells its return through an alias.
public func q3AliasReturn() -> Q3Count { 1 }

/// Function that spells its parameter through an alias.
public func q3AliasParam(_ a: Q3Count) {}

/// Function whose dictionary spelling changes.
public func q3Dict(_ a: Dictionary<String, Int>) {}

/// Function whose optional spelling changes.
public func q3Opt(_ a: Int?) {}

/// Struct that gains an internal initializer.
public struct Q3InternalInit {
    /// Creates it.
    public init() {}
    init(secret: Int) {}
}

/// Function whose default value expression is reformatted.
public func q3DefaultSame(a: Int = (1)) {}

/// Struct whose members are documented later.
public struct Q3Docs {
    /// Creates it.
    public init() {}
}

/// Function that is renamed on a private helper.
public func q3UsesHelper() { other3() }
private func other3() {}

/// Function that gains a deprecation message.
@available(*, deprecated, message: "Use something else.")
public func q3Deprecated() {}
