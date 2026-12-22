/// Function whose label is renamed.
public func k3Label(b: Int) {}

/// Function whose default is removed.
public func k3Default(a: Int) {}

/// Struct whose var becomes let.
public struct K3VarLet {
    /// Creates it.
    public init() {}
    /// The value.
    public let value: Int = 0
}

/// Class whose public init becomes internal.
public class K3Init {
    /// Creates it.
    init() {}
}

/// Protocol that gains a requirement without a default.
public protocol K3Req {
    /// Existing.
    func a()
    /// New.
    func b()
}

/// Enum that loses a case.
public enum K3CaseRemoved {
    /// The a.
    case a
}

/// Enum that renames a case.
public enum K3CaseRenamed {
    /// The a.
    case z
}

/// Function that starts to throw.
public func k3Throws() throws {}

/// Function that becomes async.
public func k3Async() async {}

/// Class that becomes final.
public final class K3Final {
    /// Creates it.
    public init() {}
}

/// Struct that loses a method.
public struct K3MethodRemoved {
    /// Creates it.
    public init() {}
}

/// Function whose return becomes optional.
public func k3Optional() -> Int? { 1 }

/// Parent protocol.
public protocol K3Parent {
    /// Parent requirement.
    func p()
}

/// Child protocol that loses its parent.
public protocol K3Child {}

/// Struct whose property becomes optional.
public struct K3PropOpt {
    /// Creates it.
    public init() {}
    /// The value.
    public var value: Int? = 0
}

/// Function whose generic constraint tightens.
public func k3Tighten<T: Hashable>(_ a: T) {}

/// Function whose parameter becomes inout.
public func k3Inout(_ a: inout Int) {}

/// Alias whose target changes.
public typealias K3Alias = String

/// Base class.
public class K3Base {
    /// Creates it.
    public init() {}
}

/// Subclass that loses its superclass.
public class K3Sub {}

/// Struct whose method stops being static.
public struct K3Static {
    /// The method.
    public func m() {}
}

/// Global that becomes a constant.
public let k3Global: Int = 0

/// Function that loses a parameter.
public func k3Param(a: Int) {}

/// Struct that loses Hashable.
public struct K3Hash {
    /// Creates it.
    public init() {}
}

/// Enum whose raw type changes.
public enum K3Raw: String {
    /// The a.
    case a = "1"
}
