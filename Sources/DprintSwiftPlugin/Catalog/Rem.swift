/// Function that is removed.
public func goneFunc() {}

/// Struct that is removed.
public struct GoneStruct {
    /// Creates it.
    public init() {}
}

/// Class that is removed.
public class GoneClass {
    /// Creates it.
    public init() {}
}

/// Protocol that is removed.
public protocol GoneProtocol {}

/// Alias that is removed.
public typealias GoneAlias = Int

/// Constant that is removed.
public let goneLet: Int = 1

/// Enum whose case is removed.
public enum Cases {
    /// Case that is removed.
    case gone
    /// Case that stays.
    case stays
}

/// Struct whose property is removed.
public struct Props {
    /// Property that is removed.
    public var goneProp: Int = 0
    /// Property that stays.
    public var stays: Int = 0
    /// Creates it.
    public init() {}
}

/// Class whose methods are removed.
public class Methods {
    /// Creates it.
    public init() {}
    /// Method that is removed.
    public func goneMethod() {}
    /// Method that stays.
    public func stays() {}
}

extension Methods {
    /// Extension method that is removed.
    public func goneExt() {}
}

/// Protocol whose requirement is removed.
public protocol Reqs {
    /// Requirement that is removed.
    func goneReq()
    /// Requirement that stays.
    func stays()
}

/// Struct whose initializer is removed.
public struct Inits {
    /// Creates it.
    public init() {}
    /// Initializer that is removed.
    public init(gone: Int) {}
}

/// Struct whose subscript is removed.
public struct Subs {
    /// Creates it.
    public init() {}
    /// Subscript that is removed.
    public subscript(gone index: Int) -> Int { index }
}

/// Struct whose operator is removed.
public struct Vec {
    /// Creates it.
    public init() {}
    /// Operator that is removed.
    public static func + (lhs: Vec, rhs: Vec) -> Vec { lhs }
}

/// Function that is renamed.
public func oldName() {}
