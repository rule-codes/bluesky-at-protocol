extension W3C.DID {

    static let longestInAtproto = 2048

    init(inAtproto text: some StringProtocol) throws(Bluesky.ATProtocol.Error) {
        guard text.utf8.count <= Self.longestInAtproto else { throw .identifier }
        do throws(W3C.DID.Error) {
            try self.init(text)
        } catch {
            throw .identifier
        }
        guard method.utf8.allSatisfy(\.isASCIILetter) else { throw .identifier }
    }
}
