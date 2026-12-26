extension Bluesky.ATProtocol.TID {

    public init(microseconds: UInt64, clock: UInt16) {
        let number = (microseconds & ((1 << 53) - 1)) << 10 | UInt64(clock & 0x3ff)
        let digits = Array("234567abcdefghijklmnopqrstuvwxyz".utf8)
        var bytes: [UInt8] = []
        bytes.reserveCapacity(13)
        for index in 0..<13 {
            bytes.append(digits[Int((number >> (UInt64(12 - index) * 5)) & 31)])
        }
        self.init(sortable: String(decoding: bytes, as: UTF8.self))
    }
}
