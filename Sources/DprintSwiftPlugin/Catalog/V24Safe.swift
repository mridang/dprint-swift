/// Function whose result becomes discardable.
@discardableResult
public func v24Discard() -> Int { 0 }

/// Function whose parameter gains an internal name.
public func v24Label(x y: Int) {}

/// Function whose error type is spelled with any.
public func v24Any(_ e: any Error) {}

/// Alias whose target spelling changes.
public typealias V24Arr = Array<Int>

/// Function whose dictionary spelling changes.
public func v24Dict(_ a: Dictionary<String, Int>) {}

/// Protocol that gains a default implementation.
public protocol V24Proto {
    /// The requirement.
    func req()
}

extension V24Proto {
    /// The default requirement.
    public func req() {}
}

/// Protocol whose associated type gains a default.
public protocol V24Assoc {
    /// The element.
    associatedtype Item = Int
}

/// Function whose closure becomes escaping.
public func v24Esc(_ f: @escaping () -> Void) {}

/// Class whose property becomes lazy.
public class V24Lazy {
    /// Creates it.
    public init() {}
    /// The value.
    public var value: Int = 1
}

/// Class whose property becomes weak.
public class V24Weak {
    /// Creates it.
    public init() {}
    /// The delegate.
    public var delegate: AnyObject?
}

/// Final class whose method gains final.
public final class V24Final {
    /// Creates it.
    public init() {}
    /// Runs.
    public func run() {}
}

/// Struct whose stored property becomes computed.
public struct V24Comp {
    /// Creates it.
    public init() {}
    /// The value.
    public var x: Int = 0
}

/// Struct whose property gains an observer.
public struct V24Obs {
    /// Creates it.
    public init() {}
    /// The value.
    public var x: Int = 0
}

/// Function whose availability is lowered.
@available(macOS 14.0, *)
public func v24Avail() {}

/// Enum whose cases are reordered.
public enum V24Order {
    /// The first case.
    case a
    /// The second case.
    case b
}
