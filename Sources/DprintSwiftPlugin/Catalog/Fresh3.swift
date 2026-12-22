/// Function whose label is renamed.
public func k3Label(a: Int) {}

/// Function whose default is removed.
public func k3Default(a: Int = 0) {}

/// Struct whose var becomes let.
public struct K3VarLet {
    /// Creates it.
    public init() {}
    /// The value.
    public var value: Int = 0
}

/// Class whose public init becomes internal.
public class K3Init {
    /// Creates it.
    public init() {}
}

/// Protocol that gains a requirement without a default.
public protocol K3Req {
    /// Existing.
    func a()
}

/// Enum that loses a case.
public enum K3CaseRemoved {
    /// The a.
    case a
    /// The b.
    case b
}

/// Enum that renames a case.
public enum K3CaseRenamed {
    /// The a.
    case a
}

/// Function that starts to throw.
public func k3Throws() {}

/// Function that becomes async.
public func k3Async() {}

/// Class that becomes final.
public class K3Final {
    /// Creates it.
    public init() {}
}

/// Struct that loses a method.
public struct K3MethodRemoved {
    /// Creates it.
    public init() {}
    /// The method.
    public func gone() {}
}

/// Function whose return becomes optional.
public func k3Optional() -> Int { 1 }

/// Parent protocol.
public protocol K3Parent {
    /// Parent requirement.
    func p()
}

/// Child protocol that loses its parent.
public protocol K3Child: K3Parent {}

/// Struct whose property becomes optional.
public struct K3PropOpt {
    /// Creates it.
    public init() {}
    /// The value.
    public var value: Int = 0
}

/// Function whose generic constraint tightens.
public func k3Tighten<T>(_ a: T) {}

/// Function whose parameter becomes inout.
public func k3Inout(_ a: Int) {}

/// Alias whose target changes.
public typealias K3Alias = Int

/// Base class.
public class K3Base {
    /// Creates it.
    public init() {}
}

/// Subclass that loses its superclass.
public class K3Sub: K3Base {}

/// Struct whose method stops being static.
public struct K3Static {
    /// The method.
    public static func m() {}
}

/// Global that becomes a constant.
nonisolated(unsafe) public var k3Global: Int = 0

/// Function that loses a parameter.
public func k3Param(a: Int, b: Int) {}

/// Struct that loses Hashable.
public struct K3Hash: Hashable {
    /// Creates it.
    public init() {}
}

/// Enum whose raw type changes.
public enum K3Raw: Int {
    /// The a.
    case a = 1
}
