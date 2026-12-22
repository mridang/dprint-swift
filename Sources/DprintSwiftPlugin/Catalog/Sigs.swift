/// Parameter type changes.
public func paramType(a: Int64) {}

/// Parameter is added.
public func addParam(a: Int, b: Int) {}

/// Parameter is removed.
public func rmParam(a: Int) {}

/// Argument label is renamed.
public func labelRename(source a: Int) {}

/// Parameter name is renamed, label stays.
public func innerRename(_ b: Int) {}

/// Default value is removed.
public func defRemoved(a: Int) {}

/// Default value is added.
public func defAdded(a: Int = 1) {}

/// Return type changes.
public func retType() -> String { "" }

/// Return type becomes optional.
public func retOptional() -> Int? { 1 }

/// Return type stops being optional.
public func retNonOptional() -> Int { 1 }

/// Label is removed.
public func labelRemoved(_ a: Int) {}

/// Label is added.
public func labelAdded(a: Int) {}

/// Parameters are swapped.
public func swapped(b: String, a: Int) {}

/// Variadic becomes an array.
public func variadic(_ a: [Int]) {}

/// Parameter becomes optional.
public func wrapOptional(a: Int?) {}
