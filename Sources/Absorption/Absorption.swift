@frozen public enum Absorption {}

extension Absorption: Quantity.Kind {
    public static var dimension: Quantity.Dimension { Quantity.Dimension() }
}

extension Absorption {
    public typealias Value<Scalar> = Tagged<Absorption, Scalar>
}
