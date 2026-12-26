#if JSON
    import Bluesky_AT_Protocol
    import Bluesky_AT_Protocol_JSON
    import JSON
    import Testing

    @Suite
    struct `Bluesky.ATProtocol JSON Tests` {

        @Test
        func `an identifier is a JSON string`() throws {
            let text = "at://did:plc:abc/app.bsky.feed.post/3k5nobkf2w72g"
            let uri = try Bluesky.ATProtocol.URI.coder.parse(json: .string(text))
            #expect(Bluesky.ATProtocol.URI.serialize(uri).value.string == text)
        }

        @Test
        func `a string that is none is refused`() {
            #expect(throws: JSON.Error.self) { try Bluesky.ATProtocol.Handle.coder.parse(json: .string("org")) }
        }
    }
#endif
