extension Bluesky.ATProtocol {

    public struct NSID: Sendable, Hashable {

        public let authority: String

        public let name: String

        public init(_ text: some StringProtocol) throws(Bluesky.ATProtocol.Error) {
            let text = String(text)
            guard text.utf8.count <= 317, let dot = text.utf8.lastIndex(of: UInt8(ascii: ".")) else {
                throw .nsid
            }
            let authority = text.utf8[..<dot]
            let name = text.utf8[text.utf8.index(after: dot)...]
            guard Bluesky.ATProtocol.Handle.isDomain(authority, segments: 2), authority.first?.isASCIILetter == true else {
                throw .nsid
            }
            guard name.count <= 63, name.first?.isASCIILetter == true,
                name.allSatisfy({ $0.isASCIILetter || $0.isASCIIDigit })
            else { throw .nsid }
            self.authority = String(decoding: authority, as: UTF8.self).lowercased()
            self.name = String(decoding: name, as: UTF8.self)
        }
    }
}

extension Bluesky.ATProtocol.NSID: CustomStringConvertible {

    public var description: String { "\(authority).\(name)" }
}
