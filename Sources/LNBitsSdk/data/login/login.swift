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

// MARK: - Login Request

public struct LoginRequest: Codable, Sendable {
    public var username: String
    public var password: String

    enum CodingKeys: String, CodingKey {
        case username = "username"
        case password = "password"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.username = try container.decode(String.self, forKey: .username)
        self.password = try container.decode(String.self, forKey: .password)
    }

    public init(username: String, password: String) {
        self.username = username
        self.password = password
    }

    func jsonData() throws -> Data? {
        return try? JSONEncoder().encode(self)
    }

    func jsonString(encoding: String.Encoding = .utf8) throws -> String? {
        let data = try? self.jsonData()
        return String(data: data!, encoding: encoding)
    }
}

extension LoginRequest: CustomStringConvertible {
    /// - Description Debug
    public var description: String {
        return "username: \(username), password: \(password)"
    }
}

// MARK: - Login Response

public struct LoginResponse: Codable, Sendable {
    public let access_token: String
    public let token_type: String

    enum CodingKeys: String, CodingKey {
        case access_token = "access_token"
        case token_type = "token_type"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.access_token = try container.decode(String.self, forKey: .access_token)
        self.token_type = try container.decode(String.self, forKey: .token_type)
    }

    public init(access_token: String, token_type: String) {
        self.access_token = access_token
        self.token_type = token_type
    }
}

extension LoginResponse: CustomStringConvertible {
    /// - Description Debug
    public var description: String {
        return "access_token: \(access_token), token_type: \(token_type)"
    }
}
