extension Bluesky.ATProtocol.Space {

    public struct Reference: Sendable, Hashable {

        public let authority: W3C.DID

        public let type: Bluesky.ATProtocol.NSID

        public let key: Bluesky.ATProtocol.Record.Key

        public init(_ text: some StringProtocol) throws(Bluesky.ATProtocol.Error) {
            let text = String(text)
            guard text.utf8.count <= 8192, text.utf8.starts(with: "at:space/".utf8) else { throw .spaceReference }
            let parts = text.utf8.dropFirst(9).split(separator: UInt8(ascii: "/"), omittingEmptySubsequences: false)
                .map { String(decoding: $0, as: UTF8.self) }
            guard parts.count == 3 else { throw .spaceReference }
            self.authority = try W3C.DID(inAtproto: parts[0])
            self.type = try Bluesky.ATProtocol.NSID(parts[1])
            self.key = try Bluesky.ATProtocol.Record.Key(parts[2])
        }
    }
}

extension Bluesky.ATProtocol.Space.Reference: CustomStringConvertible {

    public var description: String { "at:space/\(authority)/\(type)/\(key)" }
}
