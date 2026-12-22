/// Struct that is renamed with an alias left behind.
public struct V23Old {
    /// Creates it.
    public init() {}
}

/// Struct whose stored properties are reordered.
public struct V23Fields {
    /// First.
    public var a: Int
    /// Second.
    public var b: String
    /// Creates it.
    public init(a: Int, b: String) {
        self.a = a
        self.b = b
    }
}

/// Protocol whose requirements are reordered.
public protocol V23Reqs {
    /// First requirement.
    func first()
    /// Second requirement.
    func second()
}

/// Struct whose method moves into the body.
public struct V23Body {
    /// Creates it.
    public init() {}
}

extension V23Body {
    /// Moves.
    public func moves() {}
}

/// Struct whose property becomes variable.
public struct V23Let {
    /// The value.
    public let value: Int = 1
    /// Creates it.
    public init() {}
}

/// Function whose constraint moves inline.
public func v23Where<T>(_ a: T) where T: Equatable {}

/// Function whose opaque parameter becomes generic.
public func v23Some(_ a: some Equatable) {}

/// Enum whose integer raw values become explicit.
public enum V23Int: Int {
    /// The a.
    case a
    /// The b.
    case b
}

/// Function whose closure gains parameter labels.
public func v23Closure(_ f: (Int) -> Void) {}

/// Function whose array spelling changes.
public func v23Array(_ a: Array<Int>) {}

/// Function whose void spelling changes.
public func v23Void(_ f: () -> Void) {}

/// Struct whose conformance moves to an extension.
public struct V23Conf: Equatable {
    /// Creates it.
    public init() {}
}

/// Enum whose raw value becomes explicit.
public enum V23Raw: String {
    /// The a.
    case a
    /// The b.
    case b
}

/// Struct whose constant becomes computed.
public struct V23Static {
    /// The value.
    public static let value = 1
}

/// Function whose docs gain parameter tags.
public func v23Docs(_ a: Int) -> Int { a }

/// Function whose doc comment style changes.
public func v23Style() {}

/// Function whose constraints are reordered.
public func v23Order<T: Hashable & Comparable>(_ a: T) {}

/// Function whose composition is reordered.
public func v23Comp(_ a: CustomStringConvertible & Sendable) {}

/// Function whose type is module qualified.
public func v23Qual(_ a: Int) {}

/// Enum whose cases are declared together.
public enum V23Cases {
    /// Cases.
    case a, b
}

/// Struct whose setter access changes.
public struct V23Set {
    /// The value.
    public private(set) var value = 1
    /// Creates it.
    public init() {}
}

/// Function with a note.
public func v23Note() {}
