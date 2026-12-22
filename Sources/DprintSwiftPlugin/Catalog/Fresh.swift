/// Enum whose case gains a payload.
public enum F1Payload {
    /// The a.
    case a
}

/// Enum whose payload gains a second value.
public enum F2Tuple {
    /// The p.
    case p(Int)
}

/// Class whose designated initializer gains a parameter.
public class F3Init {
    /// Creates it.
    public init(a: Int) {}
}

/// Class whose convenience initializer is removed.
public class F4Conv {
    /// Creates it.
    public init() {}
    /// Creates it with a value.
    public convenience init(value: Int) { self.init() }
}

/// Struct whose static property changes type.
public struct F5Static {
    /// The value.
    public static let value: Int = 1
}

/// Protocol whose requirement return type changes.
public protocol F6Req {
    /// Requirement.
    func req() -> Int
}

/// Protocol whose property requirement gains a setter.
public protocol F7Setter {
    /// Requirement.
    var value: Int { get }
}

/// Struct that loses a generic parameter.
public struct F9Gen<T, U> {
    /// Creates it.
    public init() {}
}

/// Extension target with a constrained extension.
public struct F10Box<Element> {
    /// Creates it.
    public init() {}
}

extension F10Box where Element: Equatable {
    /// Method in the constrained extension.
    public func same() {}
}

/// Outer type whose nested type is renamed.
public struct F11Outer {
    /// Nested type.
    public struct Inner {
        /// Creates it.
        public init() {}
    }
}

/// Function whose closure return type changes.
public func f12Closure(_ f: () -> Void) {}

/// Function whose closure gains an argument.
public func f13Closure(_ f: (Int) -> Void) {}

/// Class whose open method becomes public.
open class F14Open {
    /// Creates it.
    public init() {}
    /// Overridable method.
    open func overridable() {}
}

/// Function whose composed return loses a protocol.
public func f15Compose() -> any Equatable & Hashable { 1 }

/// Struct that loses Codable.
public struct F16Codable: Codable {
    /// Creates it.
    public init() {}
}

/// Function that becomes unavailable.
public func f17Unavailable() {}

/// Function whose availability is raised.
@available(macOS 14, *)
public func f18Availability() {}

/// Actor method that loses nonisolated.
public actor F20Actor {
    /// Creates it.
    public init() {}
    /// Method.
    nonisolated public func m() {}
}

/// Function whose tuple return changes.
public func f22Tuple() -> (Int, String) { (1, "") }

/// Enum that loses CaseIterable.
public enum F23Iter: CaseIterable {
    /// The a.
    case a
}

/// Struct whose subscript return type changes.
public struct F25Sub {
    /// Creates it.
    public init() {}
    /// Subscript.
    public subscript(i: Int) -> Int { i }
}

/// Struct whose initializer loses variadic.
public struct F27Var {
    /// Creates it.
    public init(_ a: Int...) {}
}

/// Protocol that loses AnyObject.
public protocol F29Class: AnyObject {}

/// Protocol that gains AnyObject.
public protocol F29bAdd {}

/// Struct whose setter becomes private.
public struct F30Setter {
    /// Creates it.
    public init() {}
    /// The value.
    public var value: Int = 0
}

/// Function that becomes non-generic.
public func f33Gen<T>(_ a: T) {}

/// Function whose Result error type changes.
public func f34Result() -> Result<Int, MyErr> { .success(1) }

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
    public var values: [Int] = []
}
