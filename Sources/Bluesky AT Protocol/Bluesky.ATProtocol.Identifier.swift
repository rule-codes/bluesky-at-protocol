extension Bluesky.ATProtocol {

    public enum Identifier: Sendable, Hashable {

        case did(W3C.DID)

        case handle(Bluesky.ATProtocol.Handle)
    }
}

extension Bluesky.ATProtocol.Identifier {

    public init(_ text: some StringProtocol) throws(Bluesky.ATProtocol.Error) {
        self =
            text.hasPrefix("did:")
            ? .did(try W3C.DID(inAtproto: text))
            : .handle(try Bluesky.ATProtocol.Handle(text))
    }
}

extension Bluesky.ATProtocol.Identifier: CustomStringConvertible {

    public var description: String {
        switch self {
        case .did(let did): did.description
        case .handle(let handle): handle.description
        }
    }
}
