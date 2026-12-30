// -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
//  Created by Sam Deane on 09/03/22.
//  All code (c) 2022 - present day, Elegant Chaos Limited.
// -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-

import Foundation

// String.Encoding is an immutable Foundation value type that predates
// Sendable; the wrapper adds no mutable state.
public struct ZeroTerminatedStringCoder: @unchecked Sendable {
    public static let defaultInstance = ZeroTerminatedStringCoder(encoding: .utf8)

    public let encoding: String.Encoding

    public init(encoding: String.Encoding) {
        self.encoding = encoding
    }
}

extension ZeroTerminatedStringCoder: StringDecodingPolicy {
    public func decodeString(with decoder: BinaryDecoder) throws -> String {
        var bytes: [UInt8] = []
        while let byte = try? decoder.decode(UInt8.self), byte != 0 {
            bytes.append(byte)
        }
        
        // Legacy records occasionally carry bytes that are not valid in the
        // configured encoding; decode them lossily rather than failing the
        // whole record.
        if let string = String(bytes: bytes, encoding: encoding) {
            return string
        }
        return String(decoding: bytes, as: UTF8.self)
    }
}

extension ZeroTerminatedStringCoder: StringEncodingPolicy {
    public func encodeString(_ string: String, to encoder: BinaryEncoder) throws {
        guard let bytes = string.data(using: encoding) else {
            throw EncodingError.invalidValue(string, .init(codingPath: encoder.codingPath, debugDescription: "Couldn't encode \(string) as \(encoding)"))
        }
        
        try bytes.encode(to: encoder)
        try UInt8(0).encode(to: encoder)
    }
}
