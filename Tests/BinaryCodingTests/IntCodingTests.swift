// -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
//  Created by Sam Deane on 21/02/2022.
//  All code (c) 2022 - present day, Sam Deane.
// -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-

import Foundation
import Testing

@testable import BinaryCoding

struct IntCodingTests {
    @Test func EncodeInt() throws {
        
        let encoder = DataEncoder()
        
        let expected = Data([0xF0, 0xDE, 0xBC, 0x9A, 0x78, 0x56, 0x34, 0x12])
        #expect(try encoder.encode(Int(0x123456789ABCDEF0)) == expected)
    }

    @Test func EncodeInt32() throws {
        
        let encoder = DataEncoder()
        
        let expected = Data([0x78, 0x56, 0x34, 0x12])
        #expect(try encoder.encode(Int32(0x12345678)) == expected)
    }

    @Test func EncodeInt16() throws {
        
        let encoder = DataEncoder()
        
        let expected = Data([0x34, 0x12])
        #expect(try encoder.encode(Int16(0x1234)) == expected)
    }

    @Test func EncodeInt8() throws {
        
        let encoder = DataEncoder()
        
        let expected = Data([0x12])
        #expect(try encoder.encode(Int8(0x12)) == expected)
    }

    @Test func EncodeUInt() throws {
        
        let encoder = DataEncoder()
        
        let expected = Data([0xF0, 0xDE, 0xBC, 0x9A, 0x78, 0x56, 0x34, 0x12])
        #expect(try encoder.encode(UInt(0x123456789ABCDEF0)) == expected)
    }

    @Test func EncodeUInt32() throws {
        
        let encoder = DataEncoder()
        
        let expected = Data([0x78, 0x56, 0x34, 0x12])
        #expect(try encoder.encode(UInt32(0x12345678)) == expected)
    }

    @Test func EncodeUInt16() throws {
        
        let encoder = DataEncoder()
        
        let expected = Data([0x34, 0x12])
        #expect(try encoder.encode(UInt16(0x1234)) == expected)
    }

    @Test func EncodeUInt8() throws {
        
        let encoder = DataEncoder()
        
        let expected = Data([0x12])
        #expect(try encoder.encode(UInt8(0x12)) == expected)
    }

    @Test func DecodeInt() throws {
        let data = Data([0xF0, 0xDE, 0xBC, 0x9A, 0x78, 0x56, 0x34, 0x12])
        let decoder = DataDecoder(data: data)
        
        #expect(try decoder.decode(Int.self) == 0x123456789ABCDEF0)
    }

    @Test func DecodeInt32() throws {
        
        let data = Data([0x78, 0x56, 0x34, 0x12])
        let decoder = DataDecoder(data: data)

        #expect(try decoder.decode(Int32.self) == 0x12345678)
    }

    @Test func DecodeInt16() throws {
        
        let data = Data([0x34, 0x12])
        let decoder = DataDecoder(data: data)

        #expect(try decoder.decode(Int16.self) == 0x1234)
    }

    @Test func DecodeInt8() throws {
        
        let data = Data([0x12])
        let decoder = DataDecoder(data: data)
        #expect(try decoder.decode(Int8.self) == 0x12)
    }

    @Test func DecodeUInt() throws {
        
        let data = Data([0xF0, 0xDE, 0xBC, 0x9A, 0x78, 0x56, 0x34, 0x12])
        let decoder = DataDecoder(data: data)

        #expect(try decoder.decode(UInt.self) == 0x123456789ABCDEF0)
    }

    @Test func DecodeUInt32() throws {
        
        let data = Data([0x78, 0x56, 0x34, 0x12])
        let decoder = DataDecoder(data: data)

        #expect(try decoder.decode(UInt32.self) == 0x12345678)
    }

    @Test func DecodeUInt16() throws {
        
        let data = Data([0x34, 0x12])
        let decoder = DataDecoder(data: data)

        #expect(try decoder.decode(UInt16.self) == 0x1234)
    }

    @Test func DecodeUInt8() throws {
        
        let data = Data([0x12])
        let decoder = DataDecoder(data: data)

        #expect(try decoder.decode(UInt8.self) == 0x12)
    }

}
