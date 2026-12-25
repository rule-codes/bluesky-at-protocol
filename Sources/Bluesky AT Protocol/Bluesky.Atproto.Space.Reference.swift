extension Bluesky.Atproto.Space {

    public struct Reference: Sendable, Hashable {

        public let authority: W3C.DID

        public let type: Bluesky.Atproto.NSID

        public let key: Bluesky.Atproto.Record.Key

        public init(_ text: some StringProtocol) throws(Bluesky.Atproto.Error) {
            let text = String(text)
            guard text.utf8.count <= 8192, text.utf8.starts(with: "at:space/".utf8) else { throw .spaceReference }
            let parts = text.utf8.dropFirst(9).split(separator: UInt8(ascii: "/"), omittingEmptySubsequences: false)
                .map { String(decoding: $0, as: UTF8.self) }
            guard parts.count == 3 else { throw .spaceReference }
            self.authority = try W3C.DID(inAtproto: parts[0])
            self.type = try Bluesky.Atproto.NSID(parts[1])
            self.key = try Bluesky.Atproto.Record.Key(parts[2])
        }
    }
}

extension Bluesky.Atproto.Space.Reference: CustomStringConvertible {

    public var description: String { "at:space/\(authority)/\(type)/\(key)" }
}
