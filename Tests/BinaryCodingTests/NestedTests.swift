// -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
//  Created by Sam Deane on 21/02/22.
//  All code (c) 2022 - present day, Elegant Chaos Limited.
// -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-

import Foundation
import Testing

@testable import BinaryCoding

struct NestedCodingTests {
    struct Inner: BinaryCodable, Equatable{
        let string: String
        let int: Int
    }
    
    struct Middle: BinaryCodable, Equatable {
        let inner: Inner
//        let array: [Inner]
    }
    
    struct Outer: BinaryCodable, Equatable {
        let int: Int
        let string: String
        let middle: Middle
    }

    @Test func NestedEncoding() throws {
        let value = Outer(int: 0x123456789ABCDEF, string: "Outer", middle: .init(inner: .init(string: "Inner", int: 0x123456789ABCDEF) /*,  array: [.init(string: "Array", int: 0x123456789ABCDEF)] */))
        let encoder = DataEncoder()
        let expected = Data([0xEF, 0xCD, 0xAB, 0x89, 0x67, 0x45, 0x23, 0x01, 0x4F, 0x75, 0x74, 0x65, 0x72, 0x00, 0x49, 0x6E, 0x6E, 0x65, 0x72, 0x00, 0xEF, 0xCD, 0xAB, 0x89, 0x67, 0x45, 0x23, 0x01])
        let data = try encoder.encode(value)
        
        var s: [String] = []
        for byte in data {
            s.append(String(format: "0x%02X", byte))
        }
        print(s.joined(separator: ", "))
        #expect(data == expected)
    }

    @Test func NestedDecoding() throws {
        let expected = Outer(int: 0x123456789ABCDEF, string: "Outer", middle: .init(inner: .init(string: "Inner", int: 0x123456789ABCDEF) /*, array: [.init(string: "Array", int: 0x123456789ABCDEF)] */))
        let data = Data([0xEF, 0xCD, 0xAB, 0x89, 0x67, 0x45, 0x23, 0x01, 0x4F, 0x75, 0x74, 0x65, 0x72, 0x00, 0x49, 0x6E, 0x6E, 0x65, 0x72, 0x00, 0xEF, 0xCD, 0xAB, 0x89, 0x67, 0x45, 0x23, 0x01])
        let decoder = DataDecoder(data: data)
        
        let decoded = try decoder.decode(Outer.self)

        print(decoded)
        print(expected)

        #expect(decoded == expected)
    }

}
