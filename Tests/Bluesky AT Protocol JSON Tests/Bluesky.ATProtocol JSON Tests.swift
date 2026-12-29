#if JSON
    import Bluesky_AT_Protocol
    import Bluesky_AT_Protocol_JSON
    import JSON
    import Testing

    @Suite
    struct `Bluesky.ATProtocol JSON Tests` {

        @Test
        func `a CID is a JSON string, and no other string is one`() throws {
            let text = "bafyreie5737gdxlw5i64vzichcalba3z2v5n6icifvx5xytvske7mr3hpm"
            let value = try Bluesky.ATProtocol.CID.coder.parse(json: .string(text))
            #expect(try Bluesky.ATProtocol.CID.serialize(value).value.string == text)
            #expect(throws: JSON.Error.self) { try Bluesky.ATProtocol.CID.coder.parse(json: .string("no such thing")) }
        }

        @Test
        func `a handle is a JSON string, and no other string is one`() throws {
            let text = "jay.bsky.social"
            let value = try Bluesky.ATProtocol.Handle.coder.parse(json: .string(text))
            #expect(try Bluesky.ATProtocol.Handle.serialize(value).value.string == text)
            #expect(throws: JSON.Error.self) { try Bluesky.ATProtocol.Handle.coder.parse(json: .string("no such thing")) }
        }

        @Test
        func `an identifier is a JSON string, and no other string is one`() throws {
            let text = "jay.bsky.social"
            let value = try Bluesky.ATProtocol.Identifier.coder.parse(json: .string(text))
            #expect(try Bluesky.ATProtocol.Identifier.serialize(value).value.string == text)
            #expect(throws: JSON.Error.self) { try Bluesky.ATProtocol.Identifier.coder.parse(json: .string("no such thing")) }
        }

        @Test
        func `an NSID is a JSON string, and no other string is one`() throws {
            let text = "com.example.fooBar"
            let value = try Bluesky.ATProtocol.NSID.coder.parse(json: .string(text))
            #expect(try Bluesky.ATProtocol.NSID.serialize(value).value.string == text)
            #expect(throws: JSON.Error.self) { try Bluesky.ATProtocol.NSID.coder.parse(json: .string("no such thing")) }
        }

        @Test
        func `a record key is a JSON string, and no other string is one`() throws {
            let text = "self"
            let value = try Bluesky.ATProtocol.Record.Key.coder.parse(json: .string(text))
            #expect(try Bluesky.ATProtocol.Record.Key.serialize(value).value.string == text)
            #expect(throws: JSON.Error.self) { try Bluesky.ATProtocol.Record.Key.coder.parse(json: .string("no such thing")) }
        }

        @Test
        func `a space reference is a JSON string, and no other string is one`() throws {
            let text = "at:space/did:plc:abc/com.atmoboards.forum/self"
            let value = try Bluesky.ATProtocol.Space.Reference.coder.parse(json: .string(text))
            #expect(try Bluesky.ATProtocol.Space.Reference.serialize(value).value.string == text)
            #expect(throws: JSON.Error.self) { try Bluesky.ATProtocol.Space.Reference.coder.parse(json: .string("no such thing")) }
        }

        @Test
        func `a TID is a JSON string, and no other string is one`() throws {
            let text = "3jzfcijpj2z2a"
            let value = try Bluesky.ATProtocol.TID.coder.parse(json: .string(text))
            #expect(try Bluesky.ATProtocol.TID.serialize(value).value.string == text)
            #expect(throws: JSON.Error.self) { try Bluesky.ATProtocol.TID.coder.parse(json: .string("no such thing")) }
        }

        @Test
        func `an AT URI is a JSON string, and no other string is one`() throws {
            let text = "at://did:plc:abc/app.bsky.feed.post/3k5nobkf2w72g"
            let value = try Bluesky.ATProtocol.URI.coder.parse(json: .string(text))
            #expect(try Bluesky.ATProtocol.URI.serialize(value).value.string == text)
            #expect(throws: JSON.Error.self) { try Bluesky.ATProtocol.URI.coder.parse(json: .string("no such thing")) }
        }
    }
#endif
