/// Struct that becomes a class.
public struct StructToClass {
    /// Creates it.
    public init() {}
}

/// Class that becomes a struct.
public class ClassToStruct {
    /// Creates it.
    public init() {}
}

/// Class that becomes final.
public class FinalAdded {
    /// Creates it.
    public init() {}
}

/// Class that stops being open.
open class OpenToPublic {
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
public class SuperChanged: Base {}

/// Struct that loses a conformance.
public struct ConformRemoved: Equatable {
    /// Creates it.
    public init() {}
}

/// Struct that gains a conformance.
public struct ConformAdded {
    /// Creates it.
    public init() {}
}

/// Protocol that gains a requirement.
public protocol ReqAdded {}

/// Protocol that gains a requirement with a default.
public protocol ReqDefault {}

/// Protocol that gains an associated type.
public protocol AssocAdded {}

/// Struct whose method becomes mutating.
public struct MutAdded {
    /// Creates it.
    public init() {}
    /// Method.
    public func m() {}
}

/// Struct whose method stops being mutating.
public struct MutRemoved {
    /// Creates it.
    public init() {}
    /// Method.
    public mutating func m() {}
}

/// Protocol that stops refining another.
public protocol Refined: Equatable {}

/// Struct whose subscript changes type.
public struct SubType {
    /// Creates it.
    public init() {}
    /// Subscript.
    public subscript(index: Int) -> Int { index }
}

/// Class whose method changes from class to static.
open class ClassMethod {
    /// Creates it.
    public init() {}
    /// Method.
    open class func m() {}
}
