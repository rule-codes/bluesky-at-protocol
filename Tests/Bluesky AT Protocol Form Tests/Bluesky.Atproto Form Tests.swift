#if Form
    import Bluesky_AT_Protocol
    import Bluesky_AT_Protocol_Form
    import Form
    import Testing

    @Suite
    struct `Bluesky.Atproto Form Tests` {

        @Test
        func `an identifier is a form value`() throws {
            var node = Form.Node.value("jay.bsky.social")
            let identifier = try Bluesky.Atproto.Identifier.fields.parse(&node)
            #expect(identifier.description == "jay.bsky.social")
        }
    }
#endif
