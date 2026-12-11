public import Geometry

@available(*, deprecated, message: "rewrite: Geometry::Geometry")
public typealias GeometryTypeAlias = Geometry

extension WHATWG.HTML {

    @frozen public enum Space {}

    public typealias Geometry<Scalar> = Geometry::Geometry<Scalar, WHATWG.HTML.Space>
}

extension WHATWG.HTML {

    public typealias Point = WHATWG.HTML.Geometry<Int>.Point<2>

    public typealias Rectangle<Scalar> = WHATWG.HTML.Geometry<Scalar>.Rectangle
}
