extension Shear where N == 2 {
    public static func horizontal(_ factor: Scale<1, Scalar>) throws(Error) -> Self {
        try Self(target: .primary, source: .secondary, factor: factor)
    }

    public static func vertical(_ factor: Scale<1, Scalar>) throws(Error) -> Self {
        try Self(target: .secondary, source: .primary, factor: factor)
    }
}
