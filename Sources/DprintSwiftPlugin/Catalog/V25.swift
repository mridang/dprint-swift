// Verification fixture.

/// Takes an error.
public func v25Any(_ e: any Error) {}

/// Takes a value.
public func v25AnyReal(_ e: String) {}

/// A new struct.
public struct V25New { /// Creates it.
 public init() {} }
/// The old name.
public typealias V25Old = V25New

/// A class.
public class V25Lazy { /// Creates it.
 public init() {}
 /// The value.
 public lazy var value: Int = 1 }

/// A struct.
public struct V25LazyS { /// Creates it.
 public init() {}
 /// The value.
 public lazy var value: Int = 1 }

/// A holder.
public class V25Weak { /// Creates it.
 public init() {}
 /// The delegate.
 public weak var delegate: AnyObject? }

/// A payload.
public enum V25Payload {
 /// Case a.
 case a(Int)
}

/// A payload with a neighbour.
public enum V25PayloadReal {
 /// Case a.
 case a
}

/// Renamed function.
public func v25New() {}

/// Label change.
public func v25Label(b: Int) {}

/// Visibility.
func v25Vis() {}

/// Open class.
public class V25Open { /// Creates.
 public init() {} }

/// Final class.
public final class V25Final { /// Creates.
 public init() {} }

/// Default param.
public func v25Def(a: Int, b: Int = 0) {}

/// Default removed.
public func v25DefRm(a: Int) {}

/// Generic.
public func v25Gen<T: Hashable>(_ t: T) {}

/// Generic relaxed.
public func v25GenR<T>(_ t: T) {}

/// Protocol.
public protocol V25Proto {
 /// One.
 func one()
 /// Two.
 func two()
}

/// Protocol with default.
public protocol V25ProtoD {
 /// One.
 func one()
 /// Two.
 func two()
}

extension V25ProtoD {
 /// Default two.
 public func two() {}
}

/// Throws.
public func v25Throws() throws {}

/// Async.
public func v25Async() async {}

/// Deprecated.
@available(*, deprecated, message: "use other")
public func v25Dep() {}

/// A much longer description of the function.
public func v25Doc() {}

/// Optional return.
public func v25Opt() -> Int? { nil }

/// A struct with props.
public struct V25Props { /// Creates.
 public init() {}
 /// A.
 public var a: Int = 0
}

/// A struct gaining a prop.
public struct V25PropsAdd { /// Creates.
 public init() {}
 /// A.
 public var a: Int = 0
 /// B.
 public var b: Int = 0
}

/// Enum.
public enum V25Enum {
 /// A.
 case a
 /// B.
 case b
}

/// Let to var.
public struct V25LetVar { /// Creates.
 public init() {}
 /// The value.
 public var value: Int = 0 }

/// Mutating.
public struct V25Mut { /// Creates.
 public init() {}
 /// Does.
 public mutating func go() {} }

/// Static.
public struct V25Stat { /// Creates.
 public init() {}
 /// Does.
 public static func go() {} }

/// Return type.
public func v25Ret() -> Int64 { 0 }

/// Inout.
public func v25Inout(_ a: inout Int) {}

/// Variadic.
public func v25Var(_ a: Int...) {}

/// Superclass.
public class V25Sup { /// Creates.
 public init() {} }
/// Subclass.
public class V25Sub { /// Creates.
 public init() {} }
