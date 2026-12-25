import Bluesky_AT_Protocol
import Testing

@Suite
struct `Bluesky.Atproto.Handle Tests` {

    @Test(arguments: ["jay.bsky.social", "8.cn", "XX.LCS.MIT.EDU", "xn--ls8h.test"])
    func `a handle is read and written as its text`(text: String) throws {
        #expect(try Bluesky.Atproto.Handle(text).description == text.lowercased())
    }

    @Test(arguments: ["jo@hn.test", "john..test", "john.0", "cn.8", "org", "name.org.", "xn--bcher-.tld"])
    func `a text that is no handle is refused`(text: String) {
        #expect(throws: Bluesky.Atproto.Error.self) { try Bluesky.Atproto.Handle(text) }
    }

    @Test
    func `the longest handle is read and a longer one is refused`() throws {
        let longest =
            "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa.aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa.aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa.bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb"
        #expect(try Bluesky.Atproto.Handle(longest).description == longest)
        #expect(throws: Bluesky.Atproto.Error.self) {
            try Bluesky.Atproto.Handle(
                "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa.aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa.aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa.bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbba"
            )
        }
    }
}
