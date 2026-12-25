#if Form
    public import Coder
    public import Form
    public import Bluesky_AT_Protocol

    extension Bluesky.Atproto.TID: Form.Coded {

        @inlinable
        public static var fields: Map<String, Bluesky.Atproto.TID, Form.Error>.Coder<Form.Scalar<String>> {
            Form.Scalar<String>()
                .map(
                    to: { text throws(Form.Error) in
                        do throws(Bluesky.Atproto.Error) {
                            return try Bluesky.Atproto.TID(text)
                        } catch {
                            throw .invalid(path: [], value: text, expected: "TID")
                        }
                    },
                    from: { $0.description }
                )
        }
    }
#endif
