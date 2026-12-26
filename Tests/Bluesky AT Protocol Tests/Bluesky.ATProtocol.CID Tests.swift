import Bluesky_AT_Protocol
import Testing

@Suite
struct `Bluesky.ATProtocol.CID Tests` {

    @Test(arguments: ["bafyreie5737gdxlw5i64vzichcalba3z2v5n6icifvx5xytvske7mr3hpm", "bafkreie5737gdxlw5i64vzichcalba3z2v5n6icifvx5xytvske7mr3hpm"])
    func `a CID is read and written as its text`(text: String) throws {
        #expect(try Bluesky.ATProtocol.CID(text).description == text)
    }

    @Test(arguments: ["QmdfTbBqBPQ7VNxZEYEj14VmRuZBkqFbiwReogJgS1zR1n", "zb2rhe5P4gXftAwvA4eXQ5HJwsER2owDyS9sKaQRRVQPn93bA", "bafyrei", "BAFYREIE5737GDXLW5I64VZICHCALBA3Z2V5N6ICIFVX5XYTVSKE7MR3HPM"])
    func `a text that is no CID is refused`(text: String) {
        #expect(throws: Bluesky.ATProtocol.Error.self) { try Bluesky.ATProtocol.CID(text) }
    }

    @Test
    func `the longest CID is read and a longer one is refused`() throws {
        let longest = "bafyreie5737gdxlw5i64vzichcalba3z2v5n6icifvx5xytvske7mr3hpm"
        #expect(try Bluesky.ATProtocol.CID(longest).description == longest)
        #expect(throws: Bluesky.ATProtocol.Error.self) { try Bluesky.ATProtocol.CID("bafyreie5737gdxlw5i64vzichcalba3z2v5n6icifvx5xytvske7mr3hpma") }
    }
}
