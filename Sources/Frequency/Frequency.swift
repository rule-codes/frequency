@frozen public enum Frequency {}

extension Frequency: Quantity.Kind {
    public static var dimension: Quantity.Dimension { Quantity.Dimension(time: -1) }
}

extension Frequency {
    public typealias Value<Scalar> = Tagged<Frequency, Scalar>

    @inlinable
    public static func hertz<Scalar>(_ scalar: Scalar) -> Value<Scalar> {
        amount(scalar)
    }
}
