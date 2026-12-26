#if Form
    public import Coder
    public import Form
    public import Bluesky_AT_Protocol

    extension Bluesky.ATProtocol.NSID: Form.Coded {

        @inlinable
        public static var fields: Map<String, Bluesky.ATProtocol.NSID, Form.Error>.Coder<Form.Scalar<String>> {
            Form.Scalar<String>()
                .map(
                    to: { text throws(Form.Error) in
                        do throws(Bluesky.ATProtocol.Error) {
                            return try Bluesky.ATProtocol.NSID(text)
                        } catch {
                            throw .invalid(path: [], value: text, expected: "NSID")
                        }
                    },
                    from: { $0.description }
                )
        }
    }
#endif
