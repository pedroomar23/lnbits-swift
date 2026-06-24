//
//  loginAuth.swift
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

public struct LoginAuth: Codable, Sendable {
    public let id: String
    public let created_at: String
    public let updated_at: String
    public let email: String
    public let username: String
    public let pubkey: String?
    public let external_id: String?
    public let extensions: [String]
    public let wallets: [Wallet]
    public let admin: Bool
    public let super_user: Bool
    public let fiat_providers: [String?]
    public let has_password: Bool
    public let extra: Extra

    enum CodingKeys: String, CodingKey {
        case id = "id"
        case created_at = "created_at"
        case updated_at = "updated_at"
        case email = "email"
        case username = "username"
        case pubkey = "pubkey"
        case external_id = "external_id"
        case extensions = "extensions"
        case wallets = "wallets"
        case admin = "admin"
        case super_user = "super_user"
        case fiat_providers = "fiat_providers"
        case has_password = "has_password"
        case extra = "extra"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decode(String.self, forKey: .id)
        self.created_at = try container.decode(String.self, forKey: .created_at)
        self.updated_at = try container.decode(String.self, forKey: .updated_at)
        self.email = try container.decode(String.self, forKey: .email)
        self.username = try container.decode(String.self, forKey: .username)
        self.pubkey = try container.decodeIfPresent(String.self, forKey: .pubkey)
        self.external_id = try container.decodeIfPresent(String.self, forKey: .external_id)
        self.extensions = try container.decode([String].self, forKey: .extensions)
        self.wallets = try container.decode([Wallet].self, forKey: .wallets)
        self.admin = try container.decode(Bool.self, forKey: .admin)
        self.super_user = try container.decode(Bool.self, forKey: .super_user)
        self.fiat_providers = try container.decode([String].self, forKey: .fiat_providers)
        self.has_password = try container.decode(Bool.self, forKey: .has_password)
        self.extra = try container.decode(Extra.self, forKey: .extra)
    }

    public init(id: String, created_at: String, updated_at: String, email: String, username: String, pubkey: String?, external_id: String?, extensions: [String], wallets: [Wallet], admin: Bool, super_user: Bool, fiat_providers: [String], has_password: Bool, extra: Extra) {
        self.id = id
        self.created_at = created_at
        self.updated_at = updated_at
        self.email = email
        self.username = username
        self.pubkey = pubkey
        self.external_id = external_id
        self.extensions = extensions
        self.wallets = wallets
        self.admin = admin
        self.super_user = super_user
        self.fiat_providers = fiat_providers
        self.has_password = has_password
        self.extra = extra
    }
}

extension LoginAuth: CustomStringConvertible {
    /// - Description Debug
    public var description: String {
        return "id: \(id), created_at: \(created_at), updated_at: \(updated_at), email: \(email), username: \(username), pubkey: \(pubkey ?? ""), external_id: \(external_id ?? ""), extensions: \(extensions), wallets: \(wallets), admin: \(admin), super_user: \(super_user), fiat_providers: \(fiat_providers), has_password: \(has_password), extra: \(extra)"
    }
}

public struct Wallet: Codable, Sendable {
    public let id: String
    public let user: String
    public let name: String
    public let adminkey: String
    public let inkey: String
    public let deleted: Bool
    public let created_at: String
    public let updated_at: String
    public let currency: String
    public let balance_msat: Int
    public let extra: WalletExtra

    enum CodingKeys: String, CodingKey {
        case id = "id"
        case user = "user"
        case name = "name"
        case adminkey = "adminkey"
        case inkey = "inkey"
        case deleted = "deleted"
        case created_at = "created_at"
        case updated_at = "updated_at"
        case currency = "currency"
        case balance_msat = "balance_msat"
        case extra = "extra"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decode(String.self, forKey: .id)
        self.user = try container.decode(String.self, forKey: .user)
        self.name = try container.decode(String.self, forKey: .name)
        self.adminkey = try container.decode(String.self, forKey: .adminkey)
        self.inkey = try container.decode(String.self, forKey: .inkey)
        self.deleted = try container.decode(Bool.self, forKey: .deleted)
        self.created_at = try container.decode(String.self, forKey: .created_at)
        self.updated_at = try container.decode(String.self, forKey: .updated_at)
        self.currency = try container.decode(String.self, forKey: .currency)
        self.balance_msat = try container.decode(Int.self, forKey: .balance_msat)
        self.extra = try container.decode(WalletExtra.self, forKey: .extra)
    }

    public init(id: String, user: String, name: String, adminkey: String, inkey: String, deleted: Bool, created_at: String, updated_at: String, currency: String, balance_msat: Int, extra: WalletExtra) {
        self.id = id
        self.user = user
        self.name = name
        self.adminkey = adminkey
        self.inkey = inkey
        self.deleted = deleted
        self.created_at = created_at
        self.updated_at = updated_at
        self.currency = currency
        self.balance_msat = balance_msat
        self.extra = extra
    }
}

extension Wallet: CustomStringConvertible {
    /// - Description Debug
    public var description: String {
        return "id: \(id), user: \(user), name: \(name), adminkey: \(adminkey), inkey: \(inkey), deleted: \(deleted), created_at: \(created_at), updated_at: \(updated_at), currency: \(currency), balance_msat: \(balance_msat), extra: \(extra)"
    }
}

public struct WalletExtra: Codable, Sendable {
    public let icon: String
    public let color: String
    public let pinned: Bool

    enum CodingKeys: String, CodingKey {
        case icon = "icon"
        case color = "color"
        case pinned = "pinned"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.icon = try container.decode(String.self, forKey: .icon)
        self.color = try container.decode(String.self, forKey: .color)
        self.pinned = try container.decode(Bool.self, forKey: .pinned)
    }

    public init(icon: String, color: String, pinned: Bool) {
        self.icon = icon
        self.color = color
        self.pinned = pinned
    }
}

extension WalletExtra: CustomStringConvertible {
    /// - Description Debug
    public var description: String {
        return "icon: \(icon), color: \(color), pinned: \(pinned)"
    }
}

public struct Extra: Codable, Sendable {
    public let email_verified: Bool
    public let first_name: String?
    public let last_name: String?
    public let display_name: String?
    public let picture: String?
    public let provider: String
    public let visible_wallet_count: Int

    enum CodingKeys: String, CodingKey {
        case email_verified = "email_verified"
        case first_name = "first_name"
        case last_name = "last_name"
        case display_name = "display_name"
        case picture = "picture"
        case provider = "provider"
        case visible_wallet_count = "visible_wallet_count"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.email_verified = try container.decode(Bool.self, forKey: .email_verified)
        self.first_name = try container.decodeIfPresent(String.self, forKey: .first_name)
        self.last_name = try container.decodeIfPresent(String.self, forKey: .last_name)
        self.display_name = try container.decodeIfPresent(String.self, forKey: .display_name)
        self.picture = try container.decodeIfPresent(String.self, forKey: .picture)
        self.provider = try container.decode(String.self, forKey: .provider)
        self.visible_wallet_count = try container.decode(Int.self, forKey: .visible_wallet_count)
    }

    public init(email_verified: Bool, first_name: String?, last_name: String?, display_name: String?, picture: String?, provider: String, visible_wallet_count: Int) {
        self.email_verified = email_verified
        self.first_name = first_name
        self.last_name = last_name
        self.display_name = display_name
        self.picture = picture
        self.provider = provider
        self.visible_wallet_count = visible_wallet_count
    }
}

extension Extra: CustomStringConvertible {
    /// - Description Debug
    public var description: String {
        return "email_verified: \(email_verified), first_name: \(first_name ?? ""), last_name: \(last_name ?? ""), display_name: \(display_name ?? ""), picture: \(picture ?? ""), provider: \(provider), visible_wallet_count: \(visible_wallet_count)"
    }
}
