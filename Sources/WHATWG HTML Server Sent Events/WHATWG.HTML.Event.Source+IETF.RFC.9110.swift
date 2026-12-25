import IETF_RFC_2045
public import IETF_RFC_9110
public import WHATWG_HTML

extension WHATWG.HTML.Event.Source {

    public func prepare(_ headers: inout IETF.RFC.`9110`.Message.Headers) {
        if headers[.accept].isEmpty {
            headers.append(.init(name: .accept, value: .init(unchecked: WHATWG.HTML.Event.Stream.contentType.mediaType.description)))
        }
        if headers[.cacheControl].isEmpty {
            headers.append(.init(name: .cacheControl, value: .init(unchecked: "no-cache")))
        }
        headers.remove(.lastEventID)
        if let lastEventID, lastEventID != .empty {
            headers.append(.init(name: .lastEventID, value: .init(unchecked: lastEventID.description)))
        }
    }

    public mutating func open(
        _ status: IETF.RFC.`9110`.Status,
        _ headers: IETF.RFC.`9110`.Message.Headers
    ) throws(Refusal) {
        guard status == .ok else {
            close()
            throw .status(status)
        }
        let field = headers[.contentType].last
        guard let field, Self.isEventStream(field) else {
            close()
            throw .contentType(field)
        }
        if state != .closed { state = .open }
    }

    static func isEventStream(_ field: IETF.RFC.`9110`.Field.Value) -> Bool {
        do throws(IETF.RFC.`9110`.MediaType.Error) {
            let given = try IETF.RFC.`9110`.MediaType(field.text.prefix { $0 != ";" })
            let expected = WHATWG.HTML.Event.Stream.contentType
            return given.type == expected.type && given.subtype == expected.subtype
        } catch {
            return false
        }
    }
}

extension IETF.RFC.`9110`.Field.Name {

    public static var lastEventID: Self { Self(unchecked: "Last-Event-ID") }
}
