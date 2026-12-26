#if JSON
    public import Coder
    public import JSON
    public import Bluesky_AT_Protocol

    extension Bluesky.ATProtocol.Space.Reference: JSON.Coded {

        @usableFromInline
        internal static func validated(_ text: consuming String) throws(JSON.Error) -> Bluesky.ATProtocol.Space.Reference {
            do throws(Bluesky.ATProtocol.Error) {
                return try Bluesky.ATProtocol.Space.Reference(copy text)
            } catch {
                throw .typeMismatch(expected: "space reference", got: "\"\(text)\"")
            }
        }

        @usableFromInline
        internal static func text(_ value: borrowing Bluesky.ATProtocol.Space.Reference) throws(JSON.Error) -> String {
            value.description
        }

        @inlinable
        public static var coder: Map<String, Bluesky.ATProtocol.Space.Reference, JSON.Error>.Coder<JSON.String> {
            Map.Coder(upstream: JSON.String(), forward: validated, backward: text)
        }
    }
#endif
