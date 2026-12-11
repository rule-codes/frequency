public import Quantity

extension Tagged::Tagged where Tag == Frequency, Underlying: FloatingPoint {
    @inlinable
    public var period: Time.Duration.Value<Underlying> {
        Time.Duration.seconds(1 / underlying)
    }

    @inlinable
    public var angular: Frequency.Angular.Value<Underlying> {
        Frequency.Angular.amount(underlying * 2 * Underlying.pi)
    }
}
