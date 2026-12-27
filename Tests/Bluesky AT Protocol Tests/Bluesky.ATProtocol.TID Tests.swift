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

    @Test(
        arguments: [
            (0, 0), (1, 1), ((1 << 53) - 1, 1023), ((1 << 53) - 2, 1022), (1 << 53, 1024), (.max, .max),
            (0x0008_9a3c_71e5_d2f4, 0x02b6), (0xf1e2_d3c4_b5a6_9788, 0xa95d),
        ] as [(UInt64, UInt16)]
    )
    func `the characters of a TID are the base32 digits of its moment and clock`(microseconds: UInt64, clock: UInt16) {
        let alphabet = Array("234567abcdefghijklmnopqrstuvwxyz")
        let digits = Bluesky.ATProtocol.TID(microseconds: microseconds, clock: clock).description.compactMap(alphabet.firstIndex(of:))
        #expect(digits.count == 13)
        let number = digits.reduce(0 as UInt64) { $0 << 5 | UInt64($1) }
        #expect(number >> 10 == microseconds % (1 << 53))
        #expect(number % 1024 == UInt64(clock % 1024))
    }

    @Test
    func `every base32 digit is written in a TID`() {
        let written = (0..<32 as Range<UInt16>).compactMap { Bluesky.ATProtocol.TID(microseconds: 0, clock: $0).description.last }
        #expect(String(written) == "234567abcdefghijklmnopqrstuvwxyz")
    }
}
