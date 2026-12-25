#if JSON
    public import Coder
    public import JSON
    public import Bluesky_AT_Protocol

    extension Bluesky.Atproto.TID: JSON.Coded {

        @usableFromInline
        internal static func validated(_ text: consuming String) throws(JSON.Error) -> Bluesky.Atproto.TID {
            do throws(Bluesky.Atproto.Error) {
                return try Bluesky.Atproto.TID(copy text)
            } catch {
                throw .typeMismatch(expected: "TID", got: "\"\(text)\"")
            }
        }

        @usableFromInline
        internal static func text(_ value: borrowing Bluesky.Atproto.TID) throws(JSON.Error) -> String {
            value.description
        }

        @inlinable
        public static var coder: Map<String, Bluesky.Atproto.TID, JSON.Error>.Coder<JSON.String> {
            Map.Coder(upstream: JSON.String(), forward: validated, backward: text)
        }
    }
#endif
