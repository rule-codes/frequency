extension Frequency {
    @frozen public enum Angular {}
}

extension Frequency.Angular: Quantity.Kind {
    public static var dimension: Quantity.Dimension { Quantity.Dimension(time: -1) }
}

extension Frequency.Angular {
    public typealias Value<Scalar> = Tagged<Frequency.Angular, Scalar>

}
