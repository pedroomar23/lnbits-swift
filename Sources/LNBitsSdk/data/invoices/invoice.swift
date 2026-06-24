//
//  getPayments.swift
//
//  Copyright (c) 2026 Pedro Omar
//
//  Permission is hereby granted, free of charge, to any person obtaining a copy
//  of this software and associated documentation files (the "Software"), to deal
//  in the Software without restriction, including without limitation the rights
//  to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
//  copies of the Software, and to permit persons to whom the Software is
//  furnished to do so, subject to the following conditions:
//
//  The above copyright notice and this permission notice shall be included in
//  all copies or substantial portions of the Software.
//
//  THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
//  IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
//  FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
//  AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
//  LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
//  OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN
//  THE SOFTWARE.
//

import Foundation

// MARK: - Invoice Request

public struct Invoice: Codable, Sendable {
    public let bolt11: String
    public let amount: Int
    public let out: Bool
    public let unit: String

    enum CodingKeys: String, CodingKey {
        case bolt11 = "bolt11"
        case amount = "amount"
        case out = "out"
        case unit = "unit"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.bolt11 = try container.decode(String.self, forKey: .bolt11)
        self.amount = try container.decode(Int.self, forKey: .amount)
        self.out = try container.decode(Bool.self, forKey: .out)
        self.unit = try container.decode(String.self, forKey: .unit)
    }

    public init(bolt11: String, amount: Int, out: Bool, unit: String) {
        self.bolt11 = bolt11
        self.amount = amount
        self.out = out
        self.unit = unit
    }

    func jsonData() throws -> Data? {
        return try? JSONEncoder().encode(self)
    }

    func jsonString(encoding: String.Encoding = .utf8) throws -> String? {
        let data = try? self.jsonData()!
        return String(data: data!, encoding: encoding)
    }
}

extension Invoice: CustomStringConvertible {
    /// - Description Debug
    public var description: String {
        return "bolt11: \(bolt11), amount: \(amount), out: \(out), unit: \(unit)"
    }
}
