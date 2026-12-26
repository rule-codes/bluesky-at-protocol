import Bluesky_AT_Protocol
import Testing

@Suite
struct `Bluesky.ATProtocol.URI Tests` {

    @Test(arguments: ["at://did:plc:vwzwgnygau7ed7b7wt5ux7y2/app.bsky.feed.post/3k5nobkf2w72g", "at://foo.com/com.example.foo/123", "at://retr0.id"])
    func `a AT URI is read and written as its text`(text: String) throws {
        #expect(try Bluesky.ATProtocol.URI(text).description == text)
    }

    @Test(arguments: ["at://foo.com/", "at://user:pass@foo.com", "at://foo.com/example/123", "at://computer", "at://example.com:3000", "at:/foo.com"])
    func `a text that is no AT URI is refused`(text: String) {
        #expect(throws: Bluesky.ATProtocol.Error.self) { try Bluesky.ATProtocol.URI(text) }
    }

    @Test
    func `the longest AT URI is read and a longer one is refused`() throws {
        let longest = "at://did:plc:" + String(repeating: "a", count: 2040) + "/com.example.foo/" + String(repeating: "b", count: 512)
        #expect(try Bluesky.ATProtocol.URI(longest).description == longest)
        #expect(throws: Bluesky.ATProtocol.Error.self) { try Bluesky.ATProtocol.URI("at://" + String(repeating: "a", count: 8192)) }
    }
}
