#if JSON
    public import Coder
    public import JSON
    public import Bluesky_AT_Protocol

    extension Bluesky.ATProtocol.Record.Key: JSON.Coded {

        @usableFromInline
        internal static func validated(_ text: consuming String) throws(JSON.Error) -> Bluesky.ATProtocol.Record.Key {
            do throws(Bluesky.ATProtocol.Error) {
                return try Bluesky.ATProtocol.Record.Key(copy text)
            } catch {
                throw .typeMismatch(expected: "record key", got: "\"\(text)\"")
            }
        }

        @usableFromInline
        internal static func text(_ value: borrowing Bluesky.ATProtocol.Record.Key) throws(JSON.Error) -> String {
            value.description
        }

        @inlinable
        public static var coder: Map<String, Bluesky.ATProtocol.Record.Key, JSON.Error>.Coder<JSON.String> {
            Map.Coder(upstream: JSON.String(), forward: validated, backward: text)
        }
    }
#endif
