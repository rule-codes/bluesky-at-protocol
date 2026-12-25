#if Form
    public import Coder
    public import Form
    public import Bluesky_AT_Protocol

    extension Bluesky.Atproto.CID: Form.Coded {

        @inlinable
        public static var fields: Map<String, Bluesky.Atproto.CID, Form.Error>.Coder<Form.Scalar<String>> {
            Form.Scalar<String>()
                .map(
                    to: { text throws(Form.Error) in
                        do throws(Bluesky.Atproto.Error) {
                            return try Bluesky.Atproto.CID(text)
                        } catch {
                            throw .invalid(path: [], value: text, expected: "CID")
                        }
                    },
                    from: { $0.description }
                )
        }
    }
#endif
