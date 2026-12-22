// Verification fixture.

/// Takes an error.
public func v25Any(_ e: Error) {}

/// Takes a value.
public func v25AnyReal(_ e: Int) {}

/// An old struct.
public struct V25Old { /// Creates it.
 public init() {} }

/// A gone struct.
public struct V25Gone { /// Creates it.
 public init() {} }

/// A class.
public class V25Lazy { /// Creates it.
 public init() {}
 /// The value.
 public var value: Int = 1 }

/// A struct.
public struct V25LazyS { /// Creates it.
 public init() {}
 /// The value.
 public var value: Int = 1 }

/// A holder.
public class V25Weak { /// Creates it.
 public init() {}
 /// The delegate.
 public var delegate: AnyObject? }

/// A payload.
public enum V25Payload {
 /// Case a.
 case a
}

/// A payload with a neighbour.
public enum V25PayloadReal {
 /// Case a.
 case a
 /// Case b.
 case b
}

/// Renamed function.
public func v25Old() {}

/// Label change.
public func v25Label(a: Int) {}

/// Visibility.
public func v25Vis() {}

/// Open class.
open class V25Open { /// Creates.
 public init() {} }

/// Final class.
public class V25Final { /// Creates.
 public init() {} }

/// Default param.
public func v25Def(a: Int) {}

/// Default removed.
public func v25DefRm(a: Int, b: Int = 0) {}

/// Generic.
public func v25Gen<T>(_ t: T) {}

/// Generic relaxed.
public func v25GenR<T: Hashable>(_ t: T) {}

/// Protocol.
public protocol V25Proto {
 /// One.
 func one()
}

/// Protocol with default.
public protocol V25ProtoD {
 /// One.
 func one()
}

/// Throws.
public func v25Throws() {}

/// Async.
public func v25Async() {}

/// Deprecated.
public func v25Dep() {}

/// Original.
public func v25Doc() {}

/// Optional return.
public func v25Opt() -> Int { 0 }

/// A struct with props.
public struct V25Props { /// Creates.
 public init() {}
 /// A.
 public var a: Int = 0
 /// B.
 public var b: Int = 0
}

/// A struct gaining a prop.
public struct V25PropsAdd { /// Creates.
 public init() {}
 /// A.
 public var a: Int = 0
}

/// Enum.
public enum V25Enum {
 /// A.
 case a
}

/// Let to var.
public struct V25LetVar { /// Creates.
 public init() {}
 /// The value.
 public let value: Int = 0 }

/// Mutating.
public struct V25Mut { /// Creates.
 public init() {}
 /// Does.
 public func go() {} }

/// Static.
public struct V25Stat { /// Creates.
 public init() {}
 /// Does.
 public func go() {} }

/// Return type.
public func v25Ret() -> Int { 0 }

/// Inout.
public func v25Inout(_ a: Int) {}

/// Variadic.
public func v25Var(_ a: [Int]) {}

/// Superclass.
public class V25Sup { /// Creates.
 public init() {} }
/// Subclass.
public class V25Sub: V25Sup { /// Creates.
 public override init() {} }
