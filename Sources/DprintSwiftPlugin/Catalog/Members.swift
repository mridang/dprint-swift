/// Struct whose members change.
public struct Members {
    /// Creates it.
    public init() {}
    /// Property type changes.
    public var typed: String = ""
    /// Constant becomes variable.
    public var letToVar: Int = 0
    /// Variable becomes constant.
    public let varToLet: Int = 0
    /// Setter is removed.
    public var settable: Int { 0 }
    /// Static becomes instance.
    public let staticToInstance: Int = 0
    /// Instance becomes static.
    public static let instanceToStatic: Int = 0
}

/// Enum whose payload changes.
public enum Payload {
    /// Payload type changes.
    case typed(String)
    /// Payload label changes.
    case labeled(number: Int)
}

/// Enum that gains a case.
public enum CaseAdded {
    /// The a.
    case a
    /// The b.
    case b
}

/// Enum whose raw value changes.
public enum RawValue: Int {
    /// The a.
    case a = 2
}

/// Enum whose raw type changes.
public enum RawType: String {
    /// The a.
    case a = "a"
}

/// Struct whose initializer becomes failable.
public struct FailableAdded {
    /// Creates it.
    public init?() {}
}

/// Class whose initializer becomes required.
open class RequiredAdded {
    /// Creates it.
    public required init() {}
}

/// Alias whose target changes.
public typealias AliasTarget = String

/// Constant whose type changes.
public let globalType: String = ""
