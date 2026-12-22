#if Render
    @inlinable
    public func tag<T: WHATWG.HTML.View>(
        _ tagName: String,
        @WHATWG.HTML.Builder _ content: () -> T = { WHATWG.HTML.Empty() }
    ) -> WHATWG.HTML.Tag.Element<T> {
        WHATWG.HTML.Tag.Element(tag: tagName, content: content)
    }
#endif
