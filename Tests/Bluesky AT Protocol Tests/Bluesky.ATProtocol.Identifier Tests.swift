import Bluesky_AT_Protocol
import Testing

@Suite
struct `Bluesky.ATProtocol.Identifier Tests` {

    @Test(arguments: ["did:plc:ewvi7nxzyoun6zhxrhs64oiz", "retr0.id"])
    func `a DID or handle is read and written as its text`(text: String) throws {
        #expect(try Bluesky.ATProtocol.Identifier(text).description == text)
    }

    @Test(arguments: ["did:m123:val", "did:plc:", "not a handle"])
    func `a text that is no DID or handle is refused`(text: String) {
        #expect(throws: Bluesky.ATProtocol.Error.self) { try Bluesky.ATProtocol.Identifier(text) }
    }

    @Test
    func `the longest DID or handle is read and a longer one is refused`() throws {
        let longest = "did:plc:" + String(repeating: "a", count: 2040)
        #expect(try Bluesky.ATProtocol.Identifier(longest).description == longest)
        #expect(throws: Bluesky.ATProtocol.Error.self) { try Bluesky.ATProtocol.Identifier("did:plc:" + String(repeating: "a", count: 2041)) }
    }
}
