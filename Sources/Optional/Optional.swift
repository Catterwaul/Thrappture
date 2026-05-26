// MARK: - ThrowingPropertyWrapper
extension Optional: ThrowingPropertyWrapper {
  @inlinable public init(catching value: @autoclosure () throws(Nil) -> Wrapped) {
    self = try? value()
  }
  
  @inlinable public var value: Wrapped {
    get throws(Nil) {
      guard let self else { throw nil as Nil }
      return self
    }
  }

  @inlinable public mutating func set(_ newValue: @autoclosure () throws(Nil) -> Wrapped) {
    self = try? newValue()
  }
}
