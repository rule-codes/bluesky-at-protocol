#if Form
    import Bluesky_AT_Protocol
    import Bluesky_AT_Protocol_Form
    import Form
    import Testing

    @Suite
    struct `Bluesky.ATProtocol Form Tests` {

        @Test
        func `a CID is a form value, and no other value is one`() throws {
            let text = "bafyreie5737gdxlw5i64vzichcalba3z2v5n6icifvx5xytvske7mr3hpm"
            var node = Form.Node.value(text)
            let value = try Bluesky.ATProtocol.CID.fields.parse(&node)
            var written = Form.Node.value("")
            try Bluesky.ATProtocol.CID.fields.serialize(value, into: &written)
            #expect(written == .value(text))
            var other = Form.Node.value("no such thing")
            #expect(throws: Form.Error.self) { try Bluesky.ATProtocol.CID.fields.parse(&other) }
        }

        @Test
        func `a handle is a form value, and no other value is one`() throws {
            let text = "jay.bsky.social"
            var node = Form.Node.value(text)
            let value = try Bluesky.ATProtocol.Handle.fields.parse(&node)
            var written = Form.Node.value("")
            try Bluesky.ATProtocol.Handle.fields.serialize(value, into: &written)
            #expect(written == .value(text))
            var other = Form.Node.value("no such thing")
            #expect(throws: Form.Error.self) { try Bluesky.ATProtocol.Handle.fields.parse(&other) }
        }

        @Test
        func `an identifier is a form value, and no other value is one`() throws {
            let text = "jay.bsky.social"
            var node = Form.Node.value(text)
            let value = try Bluesky.ATProtocol.Identifier.fields.parse(&node)
            var written = Form.Node.value("")
            try Bluesky.ATProtocol.Identifier.fields.serialize(value, into: &written)
            #expect(written == .value(text))
            var other = Form.Node.value("no such thing")
            #expect(throws: Form.Error.self) { try Bluesky.ATProtocol.Identifier.fields.parse(&other) }
        }

        @Test
        func `an NSID is a form value, and no other value is one`() throws {
            let text = "com.example.fooBar"
            var node = Form.Node.value(text)
            let value = try Bluesky.ATProtocol.NSID.fields.parse(&node)
            var written = Form.Node.value("")
            try Bluesky.ATProtocol.NSID.fields.serialize(value, into: &written)
            #expect(written == .value(text))
            var other = Form.Node.value("no such thing")
            #expect(throws: Form.Error.self) { try Bluesky.ATProtocol.NSID.fields.parse(&other) }
        }

        @Test
        func `a record key is a form value, and no other value is one`() throws {
            let text = "self"
            var node = Form.Node.value(text)
            let value = try Bluesky.ATProtocol.Record.Key.fields.parse(&node)
            var written = Form.Node.value("")
            try Bluesky.ATProtocol.Record.Key.fields.serialize(value, into: &written)
            #expect(written == .value(text))
            var other = Form.Node.value("no such thing")
            #expect(throws: Form.Error.self) { try Bluesky.ATProtocol.Record.Key.fields.parse(&other) }
        }

        @Test
        func `a space reference is a form value, and no other value is one`() throws {
            let text = "at:space/did:plc:abc/com.atmoboards.forum/self"
            var node = Form.Node.value(text)
            let value = try Bluesky.ATProtocol.Space.Reference.fields.parse(&node)
            var written = Form.Node.value("")
            try Bluesky.ATProtocol.Space.Reference.fields.serialize(value, into: &written)
            #expect(written == .value(text))
            var other = Form.Node.value("no such thing")
            #expect(throws: Form.Error.self) { try Bluesky.ATProtocol.Space.Reference.fields.parse(&other) }
        }

        @Test
        func `a TID is a form value, and no other value is one`() throws {
            let text = "3jzfcijpj2z2a"
            var node = Form.Node.value(text)
            let value = try Bluesky.ATProtocol.TID.fields.parse(&node)
            var written = Form.Node.value("")
            try Bluesky.ATProtocol.TID.fields.serialize(value, into: &written)
            #expect(written == .value(text))
            var other = Form.Node.value("no such thing")
            #expect(throws: Form.Error.self) { try Bluesky.ATProtocol.TID.fields.parse(&other) }
        }

        @Test
        func `an AT URI is a form value, and no other value is one`() throws {
            let text = "at://did:plc:abc/app.bsky.feed.post/3k5nobkf2w72g"
            var node = Form.Node.value(text)
            let value = try Bluesky.ATProtocol.URI.fields.parse(&node)
            var written = Form.Node.value("")
            try Bluesky.ATProtocol.URI.fields.serialize(value, into: &written)
            #expect(written == .value(text))
            var other = Form.Node.value("no such thing")
            #expect(throws: Form.Error.self) { try Bluesky.ATProtocol.URI.fields.parse(&other) }
        }
    }
#endif
