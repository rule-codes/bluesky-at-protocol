#if Form
    public import Coder
    public import Form
    public import Bluesky_AT_Protocol

    extension Bluesky.Atproto.URI: Form.Coded {

        @inlinable
        public static var fields: Map<String, Bluesky.Atproto.URI, Form.Error>.Coder<Form.Scalar<String>> {
            Form.Scalar<String>()
                .map(
                    to: { text throws(Form.Error) in
                        do throws(Bluesky.Atproto.Error) {
                            return try Bluesky.Atproto.URI(text)
                        } catch {
                            throw .invalid(path: [], value: text, expected: "AT URI")
                        }
                    },
                    from: { $0.description }
                )
        }
    }
#endif
