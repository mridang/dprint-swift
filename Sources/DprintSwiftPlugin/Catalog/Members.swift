/// Struct whose members change.
public struct Members {
    /// Creates it.
    public init() {}
    /// Property type changes.
    public var typed: Int = 0
    /// Constant becomes variable.
    public let letToVar: Int = 0
    /// Variable becomes constant.
    public var varToLet: Int = 0
    /// Setter is removed.
    public var settable: Int { get { 0 } set {} }
    /// Static becomes instance.
    public static let staticToInstance: Int = 0
    /// Instance becomes static.
    public var instanceToStatic: Int = 0
}

/// Enum whose payload changes.
public enum Payload {
    /// Payload type changes.
    case typed(Int)
    /// Payload label changes.
    case labeled(value: Int)
}

/// Enum that gains a case.
public enum CaseAdded {
    /// The a.
    case a
}

/// Enum whose raw value changes.
public enum RawValue: Int {
    /// The a.
    case a = 1
}

/// Enum whose raw type changes.
public enum RawType: Int {
    /// The a.
    case a = 1
}

/// Struct whose initializer becomes failable.
public struct FailableAdded {
    /// Creates it.
    public init() {}
}

/// Class whose initializer becomes required.
open class RequiredAdded {
    /// Creates it.
    public init() {}
}

/// Alias whose target changes.
public typealias AliasTarget = Int

/// Constant whose type changes.
public let globalType: Int = 1
