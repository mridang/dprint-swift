/// Host that gains a method.
public struct W22Host {
    /// Creates it.
    public init() {}
    /// One.
    public func one() {}
}

/// Class that gains a method and a convenience initializer.
public class W22Cls {
    /// Creates it.
    public init() {}
    /// One.
    public func one() {}
}

/// Protocol whose requirement gains a default.
public protocol W22Proto {
    /// Requirement.
    func req()
}

/// Function whose parameter widens.
public func w22Wide(_ a: Int) {}

/// Function whose return narrows.
public func w22Narrow() -> Int? { 1 }

/// Function whose constraint loosens.
public func w22Loose<T: Hashable>(_ a: T) {}

/// Struct that gains a conformance.
public struct W22Desc {
    /// Creates it.
    public init() {}
    /// The value.
    public var a: Int = 0
}

/// Function whose internal parameter name changes.
public func w22Name(label a: Int) {}

/// Struct whose property gains a setter.
public struct W22Prop {
    /// Creates it.
    public init() {}
    /// The value.
    public var x: Int { 1 }
}

/// Struct whose setter becomes public.
public struct W22Setter {
    /// Creates it.
    public init() {}
    /// The value.
    public internal(set) var x: Int = 0
}

/// Struct that gains a static constant.
public struct W22Consts {
    /// Creates it.
    public init() {}
    /// The first.
    public static let a = 1
}

/// Function that gains an attribute.
public func w22Discard() -> Int { 1 }

/// Function that gains inlinable.
public func w22Inline() -> Int { 1 }

/// Struct that gains a nested type.
public struct W22Outer {
    /// Creates it.
    public init() {}
}

/// Struct that gains a subscript.
public struct W22Sub {
    /// Creates it.
    public init() {}
    /// By index.
    public subscript(i: Int) -> Int { i }
}

/// Struct that gains an operator.
public struct W22Vec {
    /// Creates it.
    public init() {}
}

extension Array {
    /// First element or nil.
    public func w22First() -> Element? { first }
}

/// Struct that loses a method.
public struct W22Methods {
    /// Creates it.
    public init() {}
    /// Alpha.
    public func alpha() {}
}

/// Function whose parameter type changes.
public func w22ParamType(_ a: String) {}

/// Function whose return type changes.
public func w22Return() -> String { "" }

/// Function that gains a required parameter.
public func w22NeedsArg(_ a: Int, _ b: Int) {}

/// Struct whose property type changes.
public struct W22PropType {
    /// Creates it.
    public init() {}
    /// The count.
    public var count: String = ""
}

/// Enum that loses a case.
public enum W22Level {
    /// Low.
    case low
    /// High.
    case high
}

/// Protocol that gains a requirement.
public protocol W22Req {
    /// A.
    func a()
    /// B.
    func b()
}

/// Class that loses an initializer.
public class W22Init {
    /// Creates it.
    public init() {}
}

/// Function that starts to throw.
public func w22Throws() throws {}

/// Function that becomes asynchronous.
public func w22Async() async {}

/// Function whose argument label changes.
public func w22Label(b: Int) {}

/// Struct whose property loses its setter.
public struct W22Setless {
    /// Creates it.
    public init() {}
    /// The value.
    public var x: Int {
        get { 1 }
    }
}

/// Struct that loses a conformance.
public struct W22Conf {
    /// Creates it.
    public init() {}
}

/// Function whose constraint tightens.
public func w22Tight<T: Hashable>(_ a: T) {}

/// Struct that becomes a class.
public class W22Kind {
    /// Creates it.
    public init() {}
}

/// Function that loses a default.
public func w22Default(a: Int) {}

/// Enum whose associated value changes.
public enum W22Assoc {
    /// Value.
    case v(String)
}

/// Struct whose static method becomes an instance method.
public struct W22Static {
    /// Creates it.
    public init() {}
    /// Make.
    public func make() {}
}
