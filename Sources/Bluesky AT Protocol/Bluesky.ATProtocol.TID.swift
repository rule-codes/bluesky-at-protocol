extension Bluesky.ATProtocol {

    public struct TID: Sendable, Hashable {

        public let value: String

        public init(_ text: some StringProtocol) throws(Bluesky.ATProtocol.Error) {
            let bytes = text.utf8
            guard bytes.count == 13, bytes.allSatisfy(Self.isSortable), let first = bytes.first,
                first <= UInt8(ascii: "7")
                    || (UInt8(ascii: "a")...UInt8(ascii: "j")).contains(first)
            else { throw .tid }
            self.value = String(text)
        }

        init(sortable value: String) {
            self.value = value
        }
    }
}

extension Bluesky.ATProtocol.TID {

    private static func isSortable(_ byte: UInt8) -> Bool {
        switch byte {
        case UInt8(ascii: "2")...UInt8(ascii: "7"), UInt8(ascii: "a")...UInt8(ascii: "z"): true
        default: false
        }
    }
}

extension Bluesky.ATProtocol.TID: CustomStringConvertible {

    public var description: String { value }
}
