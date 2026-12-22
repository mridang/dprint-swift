/// Enum whose case gains a payload.
public enum F1Payload {
    /// The a.
    case a(Int)
}

/// Enum whose payload gains a second value.
public enum F2Tuple {
    /// The p.
    case p(Int, Int)
}

/// Class whose designated initializer gains a parameter.
public class F3Init {
    /// Creates it.
    public init(a: Int, b: Int) {}
}

/// Class whose convenience initializer is removed.
public class F4Conv {
    /// Creates it.
    public init() {}
}

/// Struct whose static property changes type.
public struct F5Static {
    /// The value.
    public static let value: String = ""
}

/// Protocol whose requirement return type changes.
public protocol F6Req {
    /// Requirement.
    func req() -> String
}

/// Protocol whose property requirement gains a setter.
public protocol F7Setter {
    /// Requirement.
    var value: Int { get set }
}

/// Struct that loses a generic parameter.
public struct F9Gen<T> {
    /// Creates it.
    public init() {}
}

/// Extension target with a constrained extension.
public struct F10Box<Element> {
    /// Creates it.
    public init() {}
}

extension F10Box where Element: Hashable {
    /// Method in the constrained extension.
    public func same() {}
}

/// Outer type whose nested type is renamed.
public struct F11Outer {
    /// Nested type.
    public struct Renamed {
        /// Creates it.
        public init() {}
    }
}

/// Function whose closure return type changes.
public func f12Closure(_ f: () -> Int) {}

/// Function whose closure gains an argument.
public func f13Closure(_ f: (Int, Int) -> Void) {}

/// Class whose open method becomes public.
open class F14Open {
    /// Creates it.
    public init() {}
    /// Overridable method.
    public func overridable() {}
}

/// Function whose composed return loses a protocol.
public func f15Compose() -> any Equatable { 1 }

/// Struct that loses Codable.
public struct F16Codable {
    /// Creates it.
    public init() {}
}

/// Function that becomes unavailable.
@available(*, unavailable)
public func f17Unavailable() {}

/// Function whose availability is raised.
@available(macOS 15, *)
public func f18Availability() {}

/// Actor method that loses nonisolated.
public actor F20Actor {
    /// Creates it.
    public init() {}
    /// Method.
    public func m() {}
}

/// Function whose tuple return changes.
public func f22Tuple() -> (Int, Int) { (1, 1) }

/// Enum that loses CaseIterable.
public enum F23Iter {
    /// The a.
    case a
}

/// Struct whose subscript return type changes.
public struct F25Sub {
    /// Creates it.
    public init() {}
    /// Subscript.
    public subscript(i: Int) -> String { "" }
}

/// Struct whose initializer loses variadic.
public struct F27Var {
    /// Creates it.
    public init(_ a: [Int]) {}
}

/// Protocol that loses AnyObject.
public protocol F29Class {}

/// Protocol that gains AnyObject.
public protocol F29bAdd: AnyObject {}

/// Struct whose setter becomes private.
public struct F30Setter {
    /// Creates it.
    public init() {}
    /// The value.
    public private(set) var value: Int = 0
}

/// Function that becomes non-generic.
public func f33Gen(_ a: Int) {}

/// Function whose Result error type changes.
public func f34Result() -> Result<Int, OtherErr> { .success(1) }

/// Error type.
public enum MyErr: Error {
    /// The a.
    case a
}

/// Other error type.
public enum OtherErr: Error {
    /// The a.
    case a
}

/// Struct whose array property changes element type.
public struct F35Arr {
    /// Creates it.
    public init() {}
    /// The values.
    public var values: [String] = []
}
