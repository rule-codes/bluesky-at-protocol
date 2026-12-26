import Bluesky_AT_Protocol
import Testing

@Suite
struct `Bluesky.ATProtocol.Record.Key Tests` {

    @Test(arguments: ["3jui7kd54zh2y", "self", "example.com", "~1.2-3_", "pre:fix"])
    func `a record key is read and written as its text`(text: String) throws {
        #expect(try Bluesky.ATProtocol.Record.Key(text).description == text)
    }

    @Test(arguments: ["alpha/beta", ".", "..", "#extra", "@handle", "any space", "dHJ1ZQ=="])
    func `a text that is no record key is refused`(text: String) {
        #expect(throws: Bluesky.ATProtocol.Error.self) { try Bluesky.ATProtocol.Record.Key(text) }
    }

    @Test
    func `the longest record key is read and a longer one is refused`() throws {
        let longest = String(repeating: "a", count: 512)
        #expect(try Bluesky.ATProtocol.Record.Key(longest).description == longest)
        #expect(throws: Bluesky.ATProtocol.Error.self) { try Bluesky.ATProtocol.Record.Key(String(repeating: "a", count: 513)) }
    }
}
