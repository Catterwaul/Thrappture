// MARK: - ThrowingPropertyWrapper
extension Optional: ThrowingPropertyWrapper {
  @inlinable public init(catching value: @autoclosure () throws(Nil) -> Wrapped) {
    self = try? value()
  }
  
  /// The `get` accessor for the wrapped value.
  @inlinable public func get() throws(Nil) -> Wrapped {
    switch self {
    case let wrapped?: return wrapped
    case nil: throw nil as Nil
    }
  }

  @inlinable public mutating func set(_ newValue: @autoclosure () throws(Nil) -> Wrapped) {
    self = try? newValue()
  }
}
