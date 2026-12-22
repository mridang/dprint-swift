/// Count alias.
public typealias Q3Count = Int

/// Box that gains members.
public struct Q3Box {
    /// Creates it.
    public init() {}
    /// The value.
    public var a: Int = 0
    /// The first member of a pair that swaps order.
    public func first() {}
    /// The second member of a pair that swaps order.
    public func second() {}
}

/// Utility enum that gains a static method.
public enum Q3Util {
    /// Existing.
    public static func old() {}
}

/// Protocol that gains an extension method.
public protocol Q3Proto {
    /// Requirement.
    func req()
}

/// Function that gains a defaulted parameter.
public func q3Def(a: Int) {}

/// Class that gains a stored property.
public class Q3Class {
    /// Creates it.
    public init() {}
}

/// Function that becomes public from internal.
func q3Internal() {}

/// Struct that gains a conformance in an extension.
public struct Q3Eq {
    /// Creates it.
    public init() {}
}

/// Function whose constraint loosens.
public func q3Loose<T: Collection>(_ a: T) where T.Element: Hashable {}

/// Function whose internal parameter name changes.
public func q3Internal2(_ a: Int) -> Int { a }

/// Class that stops being final.
public final class Q3Final {
    /// Creates it.
    public init() {}
}

/// Struct whose let becomes var.
public struct Q3LetVar {
    /// Creates it.
    public init() {}
    /// The value.
    public let value: Int = 0
}

/// Function with a comment-only change.
public func q3Comment() -> Int { 1 }

/// Struct that gains a failable initializer.
public struct Q3Failable {
    /// Creates it.
    public init() {}
}

/// Enum that gains a static var.
public enum Q3Static {
    /// The a.
    case a
}

/// Generic struct that gains a generic method.
public struct Q3Gen<T> {
    /// Creates it.
    public init() {}
}

/// Class that gains a subscript.
public class Q3Sub {
    /// Creates it.
    public init() {}
}

/// Function that spells its return through an alias.
public func q3AliasReturn() -> Int { 1 }

/// Function that spells its parameter through an alias.
public func q3AliasParam(_ a: Int) {}

/// Function whose dictionary spelling changes.
public func q3Dict(_ a: [String: Int]) {}

/// Function whose optional spelling changes.
public func q3Opt(_ a: Optional<Int>) {}

/// Struct moved to another file.
public struct Q3Moved {
    /// Creates it.
    public init() {}
}

/// Struct that gains an internal initializer.
public struct Q3InternalInit {
    /// Creates it.
    public init() {}
}

/// Function whose default value expression is reformatted.
public func q3DefaultSame(a: Int = 1) {}

/// Struct whose members are documented later.
public struct Q3Docs {
    /// Creates it.
    public init() {}
}

/// Function that is renamed on a private helper.
public func q3UsesHelper() { helper3() }
private func helper3() {}

/// Function that gains a deprecation message.
@available(*, deprecated, message: "Old.")
public func q3Deprecated() {}
