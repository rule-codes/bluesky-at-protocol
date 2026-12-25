import Bluesky_AT_Protocol
import Testing

@Suite
struct `Bluesky.Atproto.URI Tests` {

    @Test(arguments: ["at://did:plc:vwzwgnygau7ed7b7wt5ux7y2/app.bsky.feed.post/3k5nobkf2w72g", "at://foo.com/com.example.foo/123", "at://retr0.id"])
    func `a AT URI is read and written as its text`(text: String) throws {
        #expect(try Bluesky.Atproto.URI(text).description == text)
    }

    @Test(arguments: ["at://foo.com/", "at://user:pass@foo.com", "at://foo.com/example/123", "at://computer", "at://example.com:3000", "at:/foo.com"])
    func `a text that is no AT URI is refused`(text: String) {
        #expect(throws: Bluesky.Atproto.Error.self) { try Bluesky.Atproto.URI(text) }
    }

    @Test
    func `the longest AT URI is read and a longer one is refused`() throws {
        let longest = "at://did:plc:" + String(repeating: "a", count: 2040) + "/com.example.foo/" + String(repeating: "b", count: 512)
        #expect(try Bluesky.Atproto.URI(longest).description == longest)
        #expect(throws: Bluesky.Atproto.Error.self) { try Bluesky.Atproto.URI("at://" + String(repeating: "a", count: 8192)) }
    }
}
