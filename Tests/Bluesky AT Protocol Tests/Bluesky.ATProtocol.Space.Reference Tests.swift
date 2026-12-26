import Bluesky_AT_Protocol
import Testing

@Suite
struct `Bluesky.ATProtocol.Space.Reference Tests` {

    @Test(arguments: ["at:space/did:plc:abc/com.atmoboards.forum/self"])
    func `a space reference is read and written as its text`(text: String) throws {
        #expect(try Bluesky.ATProtocol.Space.Reference(text).description == text)
    }

    @Test(arguments: ["at://foo.com", "at:space/foo.com/com.example.forum/self", "at:space/did:plc:abc/com.example.forum", "at:space/did:plc:abc/com.example.forum/self/"])
    func `a text that is no space reference is refused`(text: String) {
        #expect(throws: Bluesky.ATProtocol.Error.self) { try Bluesky.ATProtocol.Space.Reference(text) }
    }

    @Test
    func `the longest space reference is read and a longer one is refused`() throws {
        let longest =
            "at:space/did:plc:" + String(repeating: "a", count: 2040)
            + "/aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa.aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa.aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa.bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb.ccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccc/"
            + String(repeating: "b", count: 512)
        #expect(try Bluesky.ATProtocol.Space.Reference(longest).description == longest)
        #expect(throws: Bluesky.ATProtocol.Error.self) { try Bluesky.ATProtocol.Space.Reference("at:space/" + String(repeating: "a", count: 8192)) }
    }
}
