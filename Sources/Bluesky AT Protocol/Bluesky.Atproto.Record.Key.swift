extension Bluesky.Atproto.Record {

    public struct Key: Sendable, Hashable {

        public let value: String

        public init(_ text: some StringProtocol) throws(Bluesky.Atproto.Error) {
            let value = String(text)
            guard value != ".", value != "..", (1...512).contains(value.utf8.count), value.utf8.allSatisfy(Self.isAllowed)
            else { throw .recordKey }
            self.value = value
        }
    }
}

extension Bluesky.Atproto.Record.Key {

    private static func isAllowed(_ byte: UInt8) -> Bool {
        switch byte {
        case UInt8(ascii: "."), UInt8(ascii: "-"), UInt8(ascii: "_"), UInt8(ascii: ":"), UInt8(ascii: "~"): true
        default: byte.isASCIILetter || byte.isASCIIDigit
        }
    }
}

extension Bluesky.Atproto.Record.Key: CustomStringConvertible {

    public var description: String { value }
}
