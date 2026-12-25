extension Bluesky.Atproto.CID {

    public enum Content: Sendable, Hashable, CaseIterable {

        case data

        case raw
    }
}

extension Bluesky.Atproto.CID.Content {

    var prefix: String {
        switch self {
        case .data: "bafyrei"
        case .raw: "bafkrei"
        }
    }
}
