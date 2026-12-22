#if Render
    import Testing

    @MainActor
    @Suite(.serialized)
    struct `Snapshot Tests` {}

    extension WHATWG.HTML.Render.Configuration {
        static var html: Self { .pretty }
    }

    func snapshot<Document: WHATWG.HTML.Document.`Protocol`>(
        as configuration: WHATWG.HTML.Render.Configuration,
        of document: () -> Document,
        matches expected: () -> String,
        sourceLocation: SourceLocation = #_sourceLocation
    ) {
        let result = WHATWG.HTML.Render.Configuration.$current.withValue(configuration) {
            Result { () throws(WHATWG.HTML.Render.Configuration.Error) in
                try String(document())
            }
        }
        switch result {
        case .success(let rendered):
            #expect(rendered == expected(), sourceLocation: sourceLocation)

        case .failure(let error):
            Issue.record(error, sourceLocation: sourceLocation)
        }
    }
#endif
