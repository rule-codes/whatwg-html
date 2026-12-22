#if Render
    import WHATWG_HTML

    extension WHATWG.HTML.Meter.Element {
        public func callAsFunction(
            @WHATWG.HTML.Builder _ content: () -> some WHATWG.HTML.View
        ) -> some WHATWG.HTML.View {
            WHATWG.HTML.Tag.Element(for: Self.self) { content() }
                .value(self.value)
                .min(self.minimum)
                .max(self.maximum)
                .low(self.low)
                .high(self.high)
                .optimum(self.optimum)
                .form(self.form)
        }
    }
#endif
