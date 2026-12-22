/// Struct that becomes a class.
public class StructToClass {
    /// Creates it.
    public init() {}
}

/// Class that becomes a struct.
public struct ClassToStruct {
    /// Creates it.
    public init() {}
}

/// Class that becomes final.
public final class FinalAdded {
    /// Creates it.
    public init() {}
}

/// Class that stops being open.
public class OpenToPublic {
    /// Creates it.
    public init() {}
}

/// Base class.
open class Base {
    /// Creates it.
    public init() {}
}

/// Other base class.
open class OtherBase {
    /// Creates it.
    public init() {}
}

/// Class whose superclass changes.
public class SuperChanged: OtherBase {}

/// Struct that loses a conformance.
public struct ConformRemoved {
    /// Creates it.
    public init() {}
}

/// Struct that gains a conformance.
public struct ConformAdded: Equatable {
    /// Creates it.
    public init() {}
}

/// Protocol that gains a requirement.
public protocol ReqAdded {
    /// New requirement.
    func added()
}

/// Protocol that gains a requirement with a default.
public protocol ReqDefault {
    /// New requirement.
    func added()
}

extension ReqDefault {
    /// Default implementation.
    public func added() {}
}

/// Protocol that gains an associated type.
public protocol AssocAdded {
    /// New type.
    associatedtype Item
}

/// Struct whose method becomes mutating.
public struct MutAdded {
    /// Creates it.
    public init() {}
    /// Method.
    public mutating func m() {}
}

/// Struct whose method stops being mutating.
public struct MutRemoved {
    /// Creates it.
    public init() {}
    /// Method.
    public func m() {}
}

/// Protocol that stops refining another.
public protocol Refined {}

/// Struct whose subscript changes type.
public struct SubType {
    /// Creates it.
    public init() {}
    /// Subscript.
    public subscript(index: String) -> Int { 0 }
}

/// Class whose method changes from class to static.
open class ClassMethod {
    /// Creates it.
    public init() {}
    /// Method.
    public static func m() {}
}
