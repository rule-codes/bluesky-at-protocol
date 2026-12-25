#if JSON
    public import Coder
    public import JSON
    public import Bluesky_AT_Protocol

    extension Bluesky.Atproto.NSID: JSON.Coded {

        @usableFromInline
        internal static func validated(_ text: consuming String) throws(JSON.Error) -> Bluesky.Atproto.NSID {
            do throws(Bluesky.Atproto.Error) {
                return try Bluesky.Atproto.NSID(copy text)
            } catch {
                throw .typeMismatch(expected: "NSID", got: "\"\(text)\"")
            }
        }

        @usableFromInline
        internal static func text(_ value: borrowing Bluesky.Atproto.NSID) throws(JSON.Error) -> String {
            value.description
        }

        @inlinable
        public static var coder: Map<String, Bluesky.Atproto.NSID, JSON.Error>.Coder<JSON.String> {
            Map.Coder(upstream: JSON.String(), forward: validated, backward: text)
        }
    }
#endif
