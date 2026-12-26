extension Bluesky.ATProtocol.CID {

    public enum Content: Sendable, Hashable, CaseIterable {

        case data

        case raw
    }
}

extension Bluesky.ATProtocol.CID.Content {

    var prefix: String {
        switch self {
        case .data: "bafyrei"
        case .raw: "bafkrei"
        }
    }
}
