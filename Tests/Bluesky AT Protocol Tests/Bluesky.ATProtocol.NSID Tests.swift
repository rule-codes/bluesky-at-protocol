import Bluesky_AT_Protocol
import Testing

@Suite
struct `Bluesky.ATProtocol.NSID Tests` {

    @Test(arguments: ["com.example.fooBar", "net.users.bob.ping", "a-0.b-1.c", "cn.8.lex.stuff", "com.example.fooBar2"])
    func `a NSID is read and written as its text`(text: String) throws {
        #expect(try Bluesky.ATProtocol.NSID(text).description == text)
    }

    @Test(arguments: ["com.exa💩ple.thing", "com.example", "com.example.3", "1.example.foo"])
    func `a text that is no NSID is refused`(text: String) {
        #expect(throws: Bluesky.ATProtocol.Error.self) { try Bluesky.ATProtocol.NSID(text) }
    }

    @Test
    func `the longest NSID is read and a longer one is refused`() throws {
        let longest =
            "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa.aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa.aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa.bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb.ccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccc"
        #expect(try Bluesky.ATProtocol.NSID(longest).description == longest)
        #expect(throws: Bluesky.ATProtocol.Error.self) {
            try Bluesky.ATProtocol.NSID(
                "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa.aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa.aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa.bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb.cccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccc"
            )
        }
    }
}
