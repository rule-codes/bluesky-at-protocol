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

extension `Bluesky.ATProtocol.TID Tests` {

    @Test
    func `a TID made from a moment and a clock is its sortable base32 text`() throws {
        #expect(Bluesky.ATProtocol.TID(microseconds: 0, clock: 0).description == "2222222222222")
        #expect(Bluesky.ATProtocol.TID(microseconds: 1, clock: 0).description == "2222222222322")
        #expect(Bluesky.ATProtocol.TID(microseconds: (1 << 53) - 1, clock: 1023).description == "bzzzzzzzzzzzz")
        let moment = Bluesky.ATProtocol.TID(microseconds: 1_795_000_000_000_000, clock: 7)
        #expect(try Bluesky.ATProtocol.TID(moment.description) == moment)
        #expect(moment.description < Bluesky.ATProtocol.TID(microseconds: 1_795_000_000_000_001, clock: 7).description)
    }
}
