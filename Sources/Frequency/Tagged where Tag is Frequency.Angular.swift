public import Quantity

extension Tagged::Tagged where Tag == Frequency.Angular, Underlying: FloatingPoint {
    @inlinable
    public var frequency: Frequency.Value<Underlying> {
        Frequency.hertz(underlying / (Underlying.pi + Underlying.pi))
    }
}
