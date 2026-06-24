//
//  register.swift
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

// MARK: - Register Request

public struct RegisterRequest: Codable, Sendable {
    public var email: String
    public var username: String
    public var password: String
    public var password_repeat: String

    enum CodingKeys: String, CodingKey {
        case email = "email"
        case username = "username"
        case password = "password"
        case password_repeat = "password_repeat"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.email = try container.decode(String.self, forKey: .email)
        self.username = try container.decode(String.self, forKey: .username)
        self.password = try container.decode(String.self, forKey: .password)
        self.password_repeat = try container.decode(String.self, forKey: .password_repeat)
    }

    public init(email: String, username: String, password: String, password_repeat: String) {
        self.email = email
        self.username = username
        self.password = password
        self.password_repeat = password_repeat
    }

    func jsonData() throws -> Data? {
        return try? JSONEncoder().encode(self)
    }

    func jsonString(encoding: String.Encoding = .utf8) throws -> String? {
        let data = try? self.jsonData()!
        return String(data: data!, encoding: encoding)
    }
}

extension RegisterRequest: CustomStringConvertible {
    /// - Description Debug
    public var description: String {
        return "email: \(email), username: \(username), password: \(password), password_repeat: \(password_repeat)"
    }
}

// MARK: - Register Response

public struct RegisterResponse: Codable, Sendable {
    public let message: String
    public let type: String

    enum CodingKeys: String, CodingKey {
        case message, type
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.message = try container.decode(String.self, forKey: .message)
        self.type = try container.decode(String.self, forKey: .type)
    }

    public init(message: String, type: String) {
        self.message = message
        self.type = type
    }
}

extension RegisterResponse: CustomStringConvertible {
    /// - Description Debug
    public var description: String {
        return "message: \(message), type: \(type)"
    }
}
