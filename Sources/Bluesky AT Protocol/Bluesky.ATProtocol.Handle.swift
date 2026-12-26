extension Bluesky.ATProtocol {

    public struct Handle: Sendable, Hashable {

        public let value: String

        public init(_ text: some StringProtocol) throws(Bluesky.ATProtocol.Error) {
            guard Self.isDomain(text.utf8, segments: 2) else { throw .handle }
            guard let last = text.utf8.split(separator: UInt8(ascii: ".")).last, last.first?.isASCIILetter == true else {
                throw .handle
            }
            self.value = text.lowercased()
        }
    }
}

extension Bluesky.ATProtocol.Handle {

    static func isDomain(_ bytes: some Swift.Collection<UInt8>, segments: Int) -> Bool {
        guard bytes.count <= 253 else { return false }
        let labels = bytes.split(separator: UInt8(ascii: "."), omittingEmptySubsequences: false)
        guard labels.count >= segments else { return false }
        let hyphen = UInt8(ascii: "-")
        return labels.allSatisfy { label in
            var last: UInt8?
            for byte in label {
                guard byte.isASCIILetter || byte.isASCIIDigit || byte == hyphen else { return false }
                last = byte
            }
            return label.count >= 1 && label.count <= 63 && label.first != hyphen && last != hyphen
        }
    }
}

extension Bluesky.ATProtocol.Handle: CustomStringConvertible {

    public var description: String { value }
}
