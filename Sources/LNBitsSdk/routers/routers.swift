//
//  routers.swift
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

enum Routers: Sendable {
    /// - URL Endpoint Api
    static let urlApi = "https://lachispa.me/api/v1"
    /// - Login
    case login(params: String)
    /// - LoginAuth
    case loginAuth
    /// - Register
    case register(params: String)
    /// - GetPayments
    case getPayments
    /// - Create Invoice
    case createInvoice(params: String)
    /// - Pay Invoice
    case payInvoice(params: String)
    /// - URL
    private var url: URL {
        return URL(string: Routers.urlApi + path)!
    }
    /// - Path
    private var path: String {
        switch self {
            case .login: return "/auth"
            case .loginAuth: return "/auth"
            case .register: return "/auth/register"
            case .getPayments: return "/payments"
            case .createInvoice: return "/payments"
            case .payInvoice: return "payments"
        }
    }
    /// - HTTP Methods
    private var httpMethod: String {
        switch self {
            case .login: return "POST"
            case .loginAuth: return "GET"
            case .register: return "POST"
            case .getPayments: return "GET"
            case .createInvoice: return "GET"
            case .payInvoice: return "GET"
        }
    }
    /// - Parameters JSONBody
    private var jsonBody: Data? {
        switch self {
            case .login(let params): return params.data(using: .utf8)
            case .loginAuth: return nil
            case .register(let params): return params.data(using: .utf8)
            case .getPayments: return nil
            case .createInvoice(let params): return params.data(using: .utf8)
            case .payInvoice(let params): return params.data(using: .utf8)
        }
    }
    /// - Parameters URLRequest
    func urlRequest() throws -> URLRequest {
        var request = URLRequest(url: url)
        request.httpBody = jsonBody
        request.httpMethod = httpMethod
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        return request
    }
}
