#if Form
    public import Coder
    public import Form
    public import Bluesky_AT_Protocol

    extension Bluesky.ATProtocol.CID: Form.Coded {

        @inlinable
        public static var fields: Map<String, Bluesky.ATProtocol.CID, Form.Error>.Coder<Form.Scalar<String>> {
            Form.Scalar<String>()
                .map(
                    to: { text throws(Form.Error) in
                        do throws(Bluesky.ATProtocol.Error) {
                            return try Bluesky.ATProtocol.CID(text)
                        } catch {
                            throw .invalid(path: [], value: text, expected: "CID")
                        }
                    },
                    from: { $0.description }
                )
        }
    }
#endif
