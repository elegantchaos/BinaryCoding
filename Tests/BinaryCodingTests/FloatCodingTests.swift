// -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
//  Created by Sam Deane on 21/02/2022.
//  All code (c) 2022 - present day, Sam Deane.
// -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-

import Foundation
import Testing

@testable import BinaryCoding

struct FloatCodingTests {
    @Test func EncodeDouble() throws {
        
        let encoder = DataEncoder()
        let expected = Data([0xAE, 0x47, 0xE1, 0x7A, 0x14, 0xAE, 0xF3, 0x3F])
        #expect(try encoder.encode(Double(1.23)) == expected)
    }

    @Test func EncodeFloat() throws {
        
        let encoder = DataEncoder()
        let expected = Data([0xA4, 0x70, 0x9D, 0x3F])
        #expect(try encoder.encode(Float(1.23)) == expected)
    }

    @Test func EncodeFloat16() throws {
        
        let encoder = DataEncoder()
        let expected = Data([0xEC, 0x3C])
        #expect(try encoder.encode(Float16(1.23)) == expected)
    }


    @Test func DecodeDouble() throws {
        let data = Data([0xAE, 0x47, 0xE1, 0x7A, 0x14, 0xAE, 0xF3, 0x3F])
        let decoder = DataDecoder(data: data)
        
        #expect(try decoder.decode(Double.self) == 1.23)
    }

    @Test func DecodeFloat() throws {
        let data = Data([0xA4, 0x70, 0x9D, 0x3F])
        let decoder = DataDecoder(data: data)
        
        #expect(try decoder.decode(Float.self) == 1.23)
    }

    @Test func DecodeFloat16() throws {
        let data = Data([0xEC, 0x3C])
        let decoder = DataDecoder(data: data)
        
        #expect(try decoder.decode(Float16.self) == Float16(1.23))
    }

}
