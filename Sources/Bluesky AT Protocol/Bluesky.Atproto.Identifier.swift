extension Bluesky.Atproto {

    public enum Identifier: Sendable, Hashable {

        case did(W3C.DID)

        case handle(Bluesky.Atproto.Handle)
    }
}

extension Bluesky.Atproto.Identifier {

    public init(_ text: some StringProtocol) throws(Bluesky.Atproto.Error) {
        self =
            text.hasPrefix("did:")
            ? .did(try W3C.DID(inAtproto: text))
            : .handle(try Bluesky.Atproto.Handle(text))
    }
}

extension Bluesky.Atproto.Identifier: CustomStringConvertible {

    public var description: String {
        switch self {
        case .did(let did): did.description
        case .handle(let handle): handle.description
        }
    }
}
