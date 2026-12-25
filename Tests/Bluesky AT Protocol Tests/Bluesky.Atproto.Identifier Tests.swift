import Bluesky_AT_Protocol
import Testing

@Suite
struct `Bluesky.Atproto.Identifier Tests` {

    @Test(arguments: ["did:plc:ewvi7nxzyoun6zhxrhs64oiz", "retr0.id"])
    func `a DID or handle is read and written as its text`(text: String) throws {
        #expect(try Bluesky.Atproto.Identifier(text).description == text)
    }

    @Test(arguments: ["did:m123:val", "did:plc:", "not a handle"])
    func `a text that is no DID or handle is refused`(text: String) {
        #expect(throws: Bluesky.Atproto.Error.self) { try Bluesky.Atproto.Identifier(text) }
    }

    @Test
    func `the longest DID or handle is read and a longer one is refused`() throws {
        let longest = "did:plc:" + String(repeating: "a", count: 2040)
        #expect(try Bluesky.Atproto.Identifier(longest).description == longest)
        #expect(throws: Bluesky.Atproto.Error.self) { try Bluesky.Atproto.Identifier("did:plc:" + String(repeating: "a", count: 2041)) }
    }
}
