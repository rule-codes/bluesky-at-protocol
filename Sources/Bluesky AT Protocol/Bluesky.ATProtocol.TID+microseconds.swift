extension Bluesky.ATProtocol.TID {

    public init(microseconds: UInt64, clock: UInt16) {
        let number = (microseconds & 0x1f_ffff_ffff_ffff) << 10 | UInt64(clock & 0x3ff)
        var bytes: [UInt8] = []
        bytes.reserveCapacity(13)
        for index in 0..<13 {
            let digit = UInt8(truncatingIfNeeded: number >> (UInt64(12 - index) * 5)) & 31
            bytes.append(digit < 6 ? UInt8(ascii: "2") &+ digit : UInt8(ascii: "a") &+ (digit &- 6))
        }
        self.init(sortable: String(decoding: bytes, as: UTF8.self))
    }
}
