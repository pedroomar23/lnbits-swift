//
//  payments.swift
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

// MARK: - Payments Requests

public struct Payments: Codable, Sendable {
    public let bolt11: String
    public let out: Bool
    public let unit: String
    public let memo: String

    enum CodingKeys: String, CodingKey {
        case bolt11 = "bolt11"
        case out = "out"
        case unit = "unit"
        case memo = "memo"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.bolt11 = try container.decode(String.self, forKey: .bolt11)
        self.out = try container.decode(Bool.self, forKey: .out)
        self.unit = try container.decode(String.self, forKey: .unit)
        self.memo = try container.decode(String.self, forKey: .memo)
    }

    public init(bolt11: String, out: Bool, unit: String, memo: String) {
        self.bolt11 = bolt11
        self.out = out
        self.unit = unit
        self.memo = memo
    }

    func jsonData() throws -> Data? {
        return try? JSONEncoder().encode(self)
    }

    func jsonString(encoding: String.Encoding = .utf8) throws -> String? {
        let data = try? self.jsonData()
        return String(data: data!, encoding: encoding)
    }
}

extension Payments: CustomStringConvertible {
    /// - Description Debug
    public var description: String {
        return "bolt11: \(bolt11), out: \(out), unit: \(unit), memo: \(memo)"
    }
}

// MARK: - Payment and Invoice Response

public struct PayInvoiceResp: Codable, Sendable {
    public let checking_id: String
    public let payment_hash: String
    public let wallet_id: String
    public let amount: Int
    public let fee: Int
    public let bolt11: String
    public let fiat_provider: String
    public let status: String
    public let memo: String?
    public let expiry: String
    public let webhook: String
    public let webhook_status: String
    public let preimage: String
    public let tag: String?
    public let extensions: String
    public let time: String
    public let created_at: String
    public let updated_at: String
    public let extra: ExtraData?

    enum CodingKeys: String, CodingKey {
        case checking_id = "cheking_id"
        case payment_hash = "payment_hash"
        case wallet_id = "wallet_id"
        case amount = "amount"
        case fee = "fee"
        case bolt11 = "bolt11"
        case fiat_provider = "fiat_provider"
        case status = "status"
        case memo = "memo"
        case expiry = "expiry"
        case webhook = "webhook"
        case webhook_status = "webhook_status"
        case preimage = "preimage"
        case tag = "tag"
        case extensions = "extension"
        case time = "time"
        case created_at = "created_at"
        case updated_at = "updated_at"
        case extra = "extra"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.checking_id = try container.decode(String.self, forKey: .checking_id)
        self.payment_hash = try container.decode(String.self, forKey: .payment_hash)
        self.wallet_id = try container.decode(String.self, forKey: .wallet_id)
        self.amount = try container.decode(Int.self, forKey: .amount)
        self.fee = try container.decode(Int.self, forKey: .fee)
        self.bolt11 = try container.decode(String.self, forKey: .bolt11)
        self.fiat_provider = try container.decode(String.self, forKey: .fiat_provider)
        self.status = try container.decode(String.self, forKey: .status)
        self.memo = try container.decodeIfPresent(String.self, forKey: .memo)
        self.expiry = try container.decode(String.self, forKey: .expiry)
        self.webhook = try container.decode(String.self, forKey: .webhook)
        self.webhook_status = try container.decode(String.self, forKey: .webhook_status)
        self.preimage = try container.decode(String.self, forKey: .preimage)
        self.tag = try container.decodeIfPresent(String.self, forKey: .tag)
        self.extensions = try container.decode(String.self, forKey: .extensions)
        self.time = try container.decode(String.self, forKey: .time)
        self.created_at = try container.decode(String.self, forKey: .created_at)
        self.updated_at = try container.decode(String.self, forKey: .updated_at)
        self.extra = try container.decodeIfPresent(ExtraData.self, forKey: .extra)
    }

    public init(checking_id: String, payment_hash: String, wallet_id: String, amount: Int, fee: Int, bolt11: String, fiat_provider: String, status: String, memo: String?, expiry: String, webhook: String, webhook_status: String, preimage: String, tag: String?, extensions: String, time: String, created_at: String, updated_at: String, extra: ExtraData?) {
        self.checking_id = checking_id
        self.payment_hash = payment_hash
        self.wallet_id = wallet_id
        self.amount = amount
        self.fee = fee
        self.bolt11 = bolt11
        self.fiat_provider = fiat_provider
        self.status = status
        self.memo = memo
        self.expiry = expiry
        self.webhook = webhook
        self.webhook_status = webhook_status
        self.preimage = preimage
        self.tag = tag
        self.extensions = extensions
        self.time = time
        self.created_at = created_at
        self.updated_at = updated_at
        self.extra = extra
    }
}

extension PayInvoiceResp: CustomStringConvertible {
    /// - Description Debug
    public var description: String {
        return "checking_id: \(checking_id), payment_hash: \(payment_hash), wallet_id: \(wallet_id), amount: \(amount), fee: \(fee), bolt11: \(bolt11), fiat_provider: \(fiat_provider), status: \(status), memo: \(memo ?? ""), expiry: \(expiry), webhook: \(webhook), webhook_status: \(webhook_status), preimage: \(preimage), tag: \(tag ?? ""), extensions: \(extensions), time: \(time), created_at: \(created_at), updated_at: \(updated_at)"
    }
}
