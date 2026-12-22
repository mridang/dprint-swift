/// Parameter type changes.
public func paramType(a: Int) {}

/// Parameter is added.
public func addParam(a: Int) {}

/// Parameter is removed.
public func rmParam(a: Int, b: Int) {}

/// Argument label is renamed.
public func labelRename(from a: Int) {}

/// Parameter name is renamed, label stays.
public func innerRename(_ a: Int) {}

/// Default value is removed.
public func defRemoved(a: Int = 1) {}

/// Default value is added.
public func defAdded(a: Int) {}

/// Return type changes.
public func retType() -> Int { 1 }

/// Return type becomes optional.
public func retOptional() -> Int { 1 }

/// Return type stops being optional.
public func retNonOptional() -> Int? { 1 }

/// Label is removed.
public func labelRemoved(a: Int) {}

/// Label is added.
public func labelAdded(_ a: Int) {}

/// Parameters are swapped.
public func swapped(a: Int, b: String) {}

/// Variadic becomes an array.
public func variadic(_ a: Int...) {}

/// Parameter becomes optional.
public func wrapOptional(a: Int) {}
