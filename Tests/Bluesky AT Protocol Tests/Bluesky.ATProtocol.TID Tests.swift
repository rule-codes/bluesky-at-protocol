import Bluesky_AT_Protocol
import Testing

@Suite
struct `Bluesky.ATProtocol.TID Tests` {

    @Test(arguments: ["3jzfcijpj2z2a", "7777777777777", "3zzzzzzzzzzzz", "2222222222222"])
    func `a TID is read and written as its text`(text: String) throws {
        #expect(try Bluesky.ATProtocol.TID(text).description == text)
    }

    @Test(arguments: ["3jzfcijpj2z21", "3JZFCIJPJ2Z2A", "3jzfcijpj2z2aa", "222", "3jzf-cij-pj2z-2a", "zzzzzzzzzzzzz", "kjzfcijpj2z2a"])
    func `a text that is no TID is refused`(text: String) {
        #expect(throws: Bluesky.ATProtocol.Error.self) { try Bluesky.ATProtocol.TID(text) }
    }

    @Test
    func `the longest TID is read and a longer one is refused`() throws {
        let longest = "jzzzzzzzzzzzz"
        #expect(try Bluesky.ATProtocol.TID(longest).description == longest)
        #expect(throws: Bluesky.ATProtocol.Error.self) { try Bluesky.ATProtocol.TID("jzzzzzzzzzzzzz") }
    }
}
