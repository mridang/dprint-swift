/// Host that gains a method.
public struct W22Host {
    /// Creates it.
    public init() {}
    /// One.
    public func one() {}
    /// Two.
    public func two() {}
}

/// Class that gains a method and a convenience initializer.
public class W22Cls {
    /// Creates it.
    public init() {}
    /// Creates it with a value.
    public convenience init(a: Int) { self.init() }
    /// One.
    public func one() {}
    /// Two.
    public func two() {}
}

/// Protocol whose requirement gains a default.
public protocol W22Proto {
    /// Requirement.
    func req()
}

extension W22Proto {
    /// Default requirement.
    public func req() {}
}

/// Function whose parameter widens.
public func w22Wide(_ a: Int?) {}

/// Function whose return narrows.
public func w22Narrow() -> Int { 1 }

/// Function whose constraint loosens.
public func w22Loose<T: Equatable>(_ a: T) {}

/// Struct that gains a conformance.
public struct W22Desc: CustomStringConvertible {
    /// Creates it.
    public init() {}
    /// The value.
    public var a: Int = 0
    /// The description.
    public var description: String { "" }
}

/// Function whose internal parameter name changes.
public func w22Name(label b: Int) {}

/// Struct whose property gains a setter.
public struct W22Prop {
    /// Creates it.
    public init() {}
    /// The value.
    public var x: Int {
        get { 1 }
        set {}
    }
}

/// Struct whose setter becomes public.
public struct W22Setter {
    /// Creates it.
    public init() {}
    /// The value.
    public var x: Int = 0
}

/// Struct that gains a static constant.
public struct W22Consts {
    /// Creates it.
    public init() {}
    /// The first.
    public static let a = 1
    /// The second.
    public static let b = 2
}

/// Function that gains an attribute.
@discardableResult
public func w22Discard() -> Int { 1 }

/// Function that gains inlinable.
@inlinable
public func w22Inline() -> Int { 1 }

/// Struct that gains a nested type.
public struct W22Outer {
    /// Creates it.
    public init() {}
    /// Inner.
    public struct Inner {
        /// Creates it.
        public init() {}
    }
}

/// Struct that gains a subscript.
public struct W22Sub {
    /// Creates it.
    public init() {}
    /// By index.
    public subscript(i: Int) -> Int { i }
    /// By name.
    public subscript(s: String) -> Int { s.count }
}

/// Struct that gains an operator.
public struct W22Vec {
    /// Creates it.
    public init() {}
    /// Adds two vectors.
    public static func + (a: W22Vec, b: W22Vec) -> W22Vec { a }
}

extension Array {
    /// First element or nil.
    public func w22First() -> Element? { first }
    /// Second element or nil.
    public func w22Second() -> Element? { count > 1 ? self[1] : nil }
}

/// Function that is removed.
public func w22Gone() {}

/// Struct that loses a method.
public struct W22Methods {
    /// Creates it.
    public init() {}
    /// Alpha.
    public func alpha() {}
    /// Beta.
    public func beta() {}
}

/// Function whose parameter type changes.
public func w22ParamType(_ a: Int) {}

/// Function whose return type changes.
public func w22Return() -> Int { 1 }

/// Function that gains a required parameter.
public func w22NeedsArg(_ a: Int) {}

/// Struct whose property type changes.
public struct W22PropType {
    /// Creates it.
    public init() {}
    /// The count.
    public var count: Int = 0
}

/// Enum that loses a case.
public enum W22Level {
    /// Low.
    case low
    /// Mid.
    case mid
    /// High.
    case high
}

/// Protocol that gains a requirement.
public protocol W22Req {
    /// A.
    func a()
}

/// Class that loses an initializer.
public class W22Init {
    /// Creates it.
    public init() {}
    /// Creates it with a value.
    public init(a: Int) {}
}

/// Function that starts to throw.
public func w22Throws() {}

/// Function that becomes asynchronous.
public func w22Async() {}

/// Function whose argument label changes.
public func w22Label(a: Int) {}

/// Struct whose property loses its setter.
public struct W22Setless {
    /// Creates it.
    public init() {}
    /// The value.
    public var x: Int {
        get { 1 }
        set {}
    }
}

/// Struct that loses a conformance.
public struct W22Conf: Equatable {
    /// Creates it.
    public init() {}
}

/// Function whose constraint tightens.
public func w22Tight<T>(_ a: T) {}

/// Alias that is removed.
public typealias W22Alias = Int

/// Struct that becomes a class.
public struct W22Kind {
    /// Creates it.
    public init() {}
}

/// Function that loses a default.
public func w22Default(a: Int = 0) {}

/// Enum whose associated value changes.
public enum W22Assoc {
    /// Value.
    case v(Int)
}

/// Struct whose static method becomes an instance method.
public struct W22Static {
    /// Creates it.
    public init() {}
    /// Make.
    public static func make() {}
}

/// Brand new function.
public func w22NewFunc() {}

/// Brand new struct.
public struct W22NewStruct {
    /// Creates it.
    public init() {}
}

/// Brand new enum.
public enum W22NewEnum {
    /// One.
    case one
}

/// Brand new protocol.
public protocol W22NewProto {
    /// Requirement.
    func req()
}

/// Brand new alias.
public typealias W22NewAlias = String
