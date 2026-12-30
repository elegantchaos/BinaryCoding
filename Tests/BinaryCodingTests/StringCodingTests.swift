// -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
//  Created by Sam Deane on 21/02/22.
//  All code (c) 2022 - present day, Elegant Chaos Limited.
// -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-

import Foundation
import Testing

@testable import BinaryCoding

struct StringCodingTests {
    struct Compound: BinaryCodable, Equatable {
        let byte: UInt8
        let string: String
        
        init(string: String) {
            self.string = string
            self.byte = 0x12
        }
    }

    @Test func EncodeStringUTF8() throws {
        let encoder = DataEncoder()
        
        let expected = Data([0x54, 0x65, 0x73, 0x74, 0x00])
        #expect(try encoder.encode("Test") == expected)
    }

    @Test func EncodeStringUTF16() throws {
        let encoder = DataEncoder(stringEncodingPolicy: LengthStringCoder(encoding: .utf16))
        
        let expected = Data([0x0A, 0x00, 0x00, 0x00, 0xFF, 0xFE, 0x54, 0x00, 0x65, 0x00, 0x73, 0x00, 0x74, 0x00])
        #expect(try encoder.encode("Test") == expected)

    }

    @Test func EncodeCompoundStringUTF8() throws {
        let encoder = DataEncoder()
        
        let expected = Data([0x12, 0x54, 0x65, 0x73, 0x74, 0x00])
        #expect(try encoder.encode(Compound(string: "Test")) == expected)
    }

    @Test func EncodeCompoundStringUTF16() throws {
        let encoder = DataEncoder(stringEncodingPolicy: LengthStringCoder(encoding: .utf16))

        let expected = Data([0x12, 0x0A, 0x00, 0x00, 0x00, 0xFF, 0xFE, 0x54, 0x00, 0x65, 0x00, 0x73, 0x00, 0x74, 0x00])
        #expect(try encoder.encode(Compound(string: "Test")) == expected)

    }
    
    
    @Test func DecodeStringUTF8() throws {
        let data = Data([0x54, 0x65, 0x73, 0x74, 0x00])
        let decoder = DataDecoder(data: data)
        
        #expect(try decoder.decode(String.self) == "Test")
    }

    @Test func DecodeCompoundStringUTF8() throws {
        let data = Data([0x12, 0x54, 0x65, 0x73, 0x74, 0x00])
        let decoder = DataDecoder(data: data)
        
        #expect(try decoder.decode(Compound.self) == Compound(string: "Test"))
    }

    @Test func DecodeStringUTF16() throws {
        let data = Data([0x0A, 0x00, 0x00, 0x00, 0xFF, 0xFE, 0x54, 0x00, 0x65, 0x00, 0x73, 0x00, 0x74, 0x00])
        let decoder = DataDecoder(data: data, stringDecodingPolicy: LengthStringCoder(encoding: .utf16))
        
        #expect(try decoder.decode(String.self) == "Test")

    }

    @Test func DecodeCompoundStringUTF16() throws {
        let data = Data([0x12, 0x0A, 0x00, 0x00, 0x00, 0xFF, 0xFE, 0x54, 0x00, 0x65, 0x00, 0x73, 0x00, 0x74, 0x00])
        let decoder = DataDecoder(data: data, stringDecodingPolicy: LengthStringCoder(encoding: .utf16))
        
        #expect(try decoder.decode(Compound.self) == Compound(string: "Test"))
    }
}

