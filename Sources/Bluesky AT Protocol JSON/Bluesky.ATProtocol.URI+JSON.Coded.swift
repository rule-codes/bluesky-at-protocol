#if JSON
    public import Coder
    public import JSON
    public import Bluesky_AT_Protocol

    extension Bluesky.ATProtocol.URI: JSON.Coded {

        @usableFromInline
        internal static func validated(_ text: consuming String) throws(JSON.Error) -> Bluesky.ATProtocol.URI {
            do throws(Bluesky.ATProtocol.Error) {
                return try Bluesky.ATProtocol.URI(copy text)
            } catch {
                throw .typeMismatch(expected: "AT URI", got: "\"\(text)\"")
            }
        }

        @usableFromInline
        internal static func text(_ value: borrowing Bluesky.ATProtocol.URI) throws(JSON.Error) -> String {
            value.description
        }

        @inlinable
        public static var coder: Map<String, Bluesky.ATProtocol.URI, JSON.Error>.Coder<JSON.String> {
            Map.Coder(upstream: JSON.String(), forward: validated, backward: text)
        }
    }
#endif
