// MARK: - ThrowingPropertyWrapper
extension Result: ThrowingPropertyWrapper {
  @inlinable public var value: Success {
    get throws(Failure) { try get() }
  }
  
  @inlinable public mutating func set(_ newValue: @autoclosure () throws(Failure) -> Success) {
    self = .init(catching: newValue)
  }
}
