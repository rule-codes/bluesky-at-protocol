extension Bluesky.ATProtocol {

    public struct CID: Sendable, Hashable {

        public let value: String

        public let content: Bluesky.ATProtocol.CID.Content

        public init(_ text: some StringProtocol) throws(Bluesky.ATProtocol.Error) {
            let value = String(text)
            guard value.utf8.count == 59, value.utf8.allSatisfy(Self.isBase32),
                let last = value.utf8.reversed().first, "aeimquy4".utf8.contains(last)
            else { throw .cid }
            guard let content = Content.allCases.first(where: { value.utf8.starts(with: $0.prefix.utf8) }) else {
                throw .cid
            }
            self.value = value
            self.content = content
        }
    }
}

extension Bluesky.ATProtocol.CID {

    private static func isBase32(_ byte: UInt8) -> Bool {
        switch byte {
        case UInt8(ascii: "a")...UInt8(ascii: "z"), UInt8(ascii: "2")...UInt8(ascii: "7"): true
        default: false
        }
    }
}

extension Bluesky.ATProtocol.CID: CustomStringConvertible {

    public var description: String { value }
}
