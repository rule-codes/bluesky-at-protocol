extension Bluesky.ATProtocol {

    public struct URI: Sendable, Hashable {

        public let authority: Bluesky.ATProtocol.Identifier

        public let collection: Bluesky.ATProtocol.NSID?

        public let key: Bluesky.ATProtocol.Record.Key?

        public init(_ text: some StringProtocol) throws(Bluesky.ATProtocol.Error) {
            let text = String(text)
            guard text.utf8.count <= 8192, text.utf8.starts(with: "at://".utf8) else { throw .uri }
            let parts = text.utf8.dropFirst(5).split(separator: UInt8(ascii: "/"), omittingEmptySubsequences: false)
                .map { String(decoding: $0, as: UTF8.self) }
            guard (1...3).contains(parts.count) else { throw .uri }
            self.authority = try Bluesky.ATProtocol.Identifier(parts[0])
            self.collection = parts.count > 1 ? try Bluesky.ATProtocol.NSID(parts[1]) : nil
            self.key = parts.count > 2 ? try Bluesky.ATProtocol.Record.Key(parts[2]) : nil
        }
    }
}

extension Bluesky.ATProtocol.URI: CustomStringConvertible {

    public var description: String {
        var text = "at://\(authority)"
        if let collection { text += "/\(collection)" }
        if let key { text += "/\(key)" }
        return text
    }
}
