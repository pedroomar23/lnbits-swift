//
//  LNBitsSdkTests.swift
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

import XCTest
@testable import LNBitsSdk
import os.log

final class LNBitsSdkTests: XCTestCase {
    private let logger = Logger()

    // MARK: - TEST Login Request

    func testLoginRequest() throws {
        let jsonString = """
            {
                "username": "string",
                "password": "string"
            }
        """
        let jsonData = jsonString.data(using: .utf8)!
        let login = try JSONDecoder().decode(LoginRequest.self, from: jsonData)
        logger.debug("✅ DEBUG: JSON RESPONSE SUCCESS \(login)")

        XCTAssertEqual(login.username, "string")
        XCTAssertEqual(login.password, "string")
    }

    // MARK: - TEST Register

    func testRegister() throws {
        let jsonString = """
        {
          "email": "string",
          "username": "string",
          "password": "stringst",
          "password_repeat": "stringst"
        }
        """
        let jsonData = jsonString.data(using: .utf8)!
        let register = try JSONDecoder().decode(RegisterRequest.self, from: jsonData)
        logger.debug("✅ DEBUG: JSON RESPONSE SUCCESS \(register)")

        XCTAssertEqual(register.email, "string")
        XCTAssertEqual(register.username, "string")
        XCTAssertEqual(register.password, "stringst")
        XCTAssertEqual(register.password_repeat, "stringst")
    }

    // MARK: - TEST Login Auth

    func testLoginAuth() throws {
        let jsonString = """
        {
          "id": "string",
          "created_at": "2026-06-08T14:57:13.794Z",
          "updated_at": "2026-06-08T14:57:13.794Z",
          "email": "string",
          "username": "string",
          "pubkey": "string",
          "external_id": "string",
          "extensions": [],
          "wallets": [],
          "admin": false,
          "super_user": false,
          "fiat_providers": [],
          "has_password": false,
          "extra": {
            "email_verified": false,
            "provider": "lnbits",
            "visible_wallet_count": 10
          }
        }
        """
        let jsonData = jsonString.data(using: .utf8)!
        let loginAuth = try JSONDecoder().decode(LoginAuth.self, from: jsonData)
        logger.debug("✅ DEBUG: JSON RESPONSE SUCCESS \(loginAuth)")

        XCTAssertEqual(loginAuth.id, "string")
        XCTAssertEqual(loginAuth.created_at, "2026-06-08T14:57:13.794Z")
        XCTAssertEqual(loginAuth.updated_at, "2026-06-08T14:57:13.794Z")
        XCTAssertEqual(loginAuth.email, "string")
        XCTAssertEqual(loginAuth.username, "string")
        XCTAssertEqual(loginAuth.pubkey, "string")
        XCTAssertEqual(loginAuth.external_id, "string")
        XCTAssertEqual(loginAuth.extensions, [])
        XCTAssertEqual(loginAuth.admin, false)
        XCTAssertEqual(loginAuth.super_user, false)
        XCTAssertEqual(loginAuth.fiat_providers, [])
        XCTAssertEqual(loginAuth.has_password, false)
        XCTAssertEqual(loginAuth.extra.email_verified, false)
        XCTAssertEqual(loginAuth.extra.provider, "lnbits")
        XCTAssertEqual(loginAuth.extra.visible_wallet_count, 10)
    }

    // MARK: - TEST GET Payments

    func testGetPayments() throws {
        let jsonString = """
        [
          {
            "checking_id": "string",
            "payment_hash": "string",
            "wallet_id": "string",
            "amount": 0,
            "fee": 0,
            "bolt11": "string",
            "fiat_provider": "string",
            "status": "pending",
            "memo": "string",
            "expiry": "2026-06-08T18:52:31.306Z",
            "webhook": "string",
            "webhook_status": "string",
            "preimage": "string",
            "tag": "string",
            "extension": "string",
            "time": "2026-06-08T18:52:31.306Z",
            "created_at": "2026-06-08T18:52:31.306Z",
            "updated_at": "2026-06-08T18:52:31.306Z",
            "extra": {}
          }
        ]
        """
        let jsonData = jsonString.data(using: .utf8)!
        let getPayments = try JSONDecoder().decode([GetPayments].self, from: jsonData)
        print("✅ DEBUG: JSON RESPONSE SUCCESS \(getPayments)")

        XCTAssertEqual(getPayments[0].checking_id, "string")
        XCTAssertEqual(getPayments[0].payment_hash, "string")
        XCTAssertEqual(getPayments[0].wallet_id, "string")
        XCTAssertEqual(getPayments[0].amount, 0)
        XCTAssertEqual(getPayments[0].fee, 0)
        XCTAssertEqual(getPayments[0].bolt11, "string")
        XCTAssertEqual(getPayments[0].fiat_provider, "string")
        XCTAssertEqual(getPayments[0].status, "pending")
        XCTAssertEqual(getPayments[0].memo, "string")
        XCTAssertEqual(getPayments[0].webhook, "string")
        XCTAssertEqual(getPayments[0].webhook_status, "string")
        XCTAssertEqual(getPayments[0].preimage, "string")
        XCTAssertEqual(getPayments[0].tag, "string")
        XCTAssertEqual(getPayments[0].time, "2026-06-08T18:52:31.306Z")
        XCTAssertEqual(getPayments[0].created_at, "2026-06-08T18:52:31.306Z")
        XCTAssertEqual(getPayments[0].updated_at, "2026-06-08T18:52:31.306Z")
    }
}
