//
//  login.swift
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
import os.log

public class LNBitsApi: @unchecked Sendable {
    /// - Patron Singlenton
    /// - NetWork Response
    /// - Logger Debug
    public static let shared = LNBitsApi()
    private let response = NetWork.shared
    private let logger = Logger()

    // MARK: - Login

    public func login(username: String, password: String, completion: @escaping (Result<LoginResponse, Error>) -> Void) async {
        /// - Parameters Login Request
        let params = try? LoginRequest(
            username: username,
            password: password
        ).jsonString()!
        logger.debug("✅ DEBUG: JSON REQUEST SUCCESS \(params!)")
        /// - Routers
        let router = Routers.login(params: params!)
        /// - Send Response
        await response.sendResponse(router: router, type: LoginResponse.self) { [self] result in
            switch result {
                case let .success(model):
                    completion(.success(model))
                    logger.debug("✅ DEBUG: JSON RESPONSE SUCCESS \(model)")
                case let .failure(error):
                    completion(.failure(error))
                    logger.error("❌ DEBUG: JSON RESPONSE FAILURE \(error.localizedDescription)")
            }
        }
    }

    // MARK: - Login Auth

    public func loginAuth(completion: @escaping (Result<LoginAuth, Error>) -> Void) async {
        /// - Router
         let router = Routers.loginAuth
        /// - Send Response
        await response.sendResponse(router: router, type: LoginAuth.self) { [self] result in
            switch result {
                case let .success(model):
                    completion(.success(model))
                    logger.debug("✅ DEBUG: JSON RESPONSE SUCCESS \(model)")
                case let .failure(error):
                    completion(.failure(error))
                    logger.error("❌ DEBUG: JSON RESPONSE FAILURE \(error.localizedDescription)")
            }
        }
    }

    // MARK: - Register

    public func register(email: String, username: String, password: String, password_repeat: String, completion: @escaping (Result<RegisterResponse, Error>) -> Void) async {
        /// - Parameters Register Request
        let params = try? RegisterRequest(
            email: email,
            username: username,
            password: password,
            password_repeat: password_repeat
        ).jsonString()!
        logger.debug("✅ DEBUG: JSON REQUEST SUCCESS \(params!)")

        /// - Router
        let router = Routers.register(params: params!)
        /// - Send Response
        await response.sendResponse(router: router, type: RegisterResponse.self) { [self] result in
            switch result {
                case let .success(model):
                    completion(.success(model))
                    logger.debug("✅ DEBUG: JSON RESPONSE SUCCESS \(model)")
                case let .failure(error):
                    completion(.failure(error))
                    logger.error("❌ DEBUG: JSON RESPONSE FAILURE \(error.localizedDescription)")
            }
        }
    }

    // MARK: - GetPayments

    public func getPayments(completion: @escaping (Result<[GetPayments], Error>) -> Void) async {
        /// - Router
        let router = Routers.getPayments
        /// - Send Response
        await response.sendResponse(router: router, type: [GetPayments].self) { [self] result in
            switch result {
                case let .success(model):
                    completion(.success(model))
                    logger.debug("✅ DEBUG: JSON RESPONSE SUCCESS \(model)")
                case let .failure(error):
                    completion(.failure(error))
                    logger.error("❌ DEBUG: JSON RESPONSE FAILURE \(error.localizedDescription)")
            }
        }
    }

    // MARK: - Pay Invoice

    public func payInvoice(bolt11: String, out: Bool, unit: String, memo: String, completion: @escaping (Result<PayInvoiceResp, Error>) -> Void) async {
        /// - Payments Request
        let params = try? Payments(
            bolt11: bolt11,
            out: out,
            unit: unit,
            memo: memo
        ).jsonString()!
         logger.debug("✅ DEBUG: JSON REQUEST SUCCESS \(params!)")
        /// - Router
        let router = Routers.payInvoice(params: params!)
        /// - Send Response
        await response.sendResponse(router: router, type: PayInvoiceResp.self) { [self] result in
            switch result {
            case let .success(model):
                completion(.success(model))
                logger.debug("✅ DEBUG: JSON RESPONSE SUCCESS \(model)")
            case let .failure(error):
                completion(.failure(error))
                logger.error("❌ DEBUG: JSON RESPONSE FAILURE \(error.localizedDescription)")
            }
        }
    }

    // - MARK: - Create Invoice

    public func createInvoice(bolt11: String, amount: Int, out: Bool, unit: String, completion: @escaping (Result<PayInvoiceResp, Error>) -> Void) async {
        /// - Invoice Request
        let params = try? Invoice(
            bolt11: bolt11,
            amount: amount,
            out: out,
            unit: unit
        ).jsonString()!
        logger.debug("✅ DEBUG: JSON REQUEST SUCCESS \(params!)")
        /// - Router Params Request
        let router = Routers.createInvoice(params: params!)
        /// - Send Response
        await response.sendResponse(router: router, type: PayInvoiceResp.self) { [self] result in
            switch result {
                case let .success(model):
                    completion(.success(model))
                    logger.debug("✅ DEBUG: JSON RESPONSE SUCCESS \(model)")
                case let .failure(error):
                    completion(.failure(error))
                    logger.error("❌ DEBUG: JSON RESPONSE FAILURE \(error.localizedDescription)")
            }
        }
    }
}
