public import Quantity

extension Tagged::Tagged where Tag == Time.Duration, Underlying: FloatingPoint {
    @inlinable
    public var frequency: Frequency.Value<Underlying> {
        Frequency.hertz(1 / underlying)
    }
}
