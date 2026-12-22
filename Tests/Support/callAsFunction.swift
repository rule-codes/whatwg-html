#if Render
    extension WHATWG.HTML.Tag {
        @inlinable
        public func callAsFunction() -> WHATWG.HTML.Tag.Element<WHATWG.HTML.Empty> {
            WHATWG.HTML.Tag.Element(tag: self.rawValue) { WHATWG.HTML.Empty() }
        }

        @inlinable
        public func callAsFunction<T: WHATWG.HTML.View>(
            @WHATWG.HTML.Builder _ content: () -> T
        ) -> WHATWG.HTML.Tag.Element<T> {
            WHATWG.HTML.Tag.Element(tag: self.rawValue, content: content)
        }
    }

    extension WHATWG.HTML.Tag.Element where Content == WHATWG.HTML.Empty {
        @inlinable
        public func callAsFunction<T: WHATWG.HTML.View>(
            @WHATWG.HTML.Builder _ content: () -> T
        ) -> WHATWG.HTML.Tag.Element<T> {
            WHATWG.HTML.Tag.Element<T>(tag: self.name, content: content)
        }
    }
#endif
