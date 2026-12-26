extension Bluesky.ATProtocol {

    public enum Error: Swift.Error, Hashable {

        case handle

        case nsid

        case tid

        case recordKey

        case identifier

        case uri

        case spaceReference

        case cid
    }
}
