public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientOidcSupportPost: Hashable, Sendable, JSON.Coded {
        public var isAllowed: Bool
        public var allowAllScopes: Bool?
        public var allowedScopes: [Auth0.ClientOidcSupportPost.AllowedScopes]?

        public init(isAllowed: Bool, allowAllScopes: Bool? = nil, allowedScopes: [Auth0.ClientOidcSupportPost.AllowedScopes]? = nil) {
            self.isAllowed = isAllowed
            self.allowAllScopes = allowAllScopes
            self.allowedScopes = allowedScopes
        }
    }
}

extension Auth0.ClientOidcSupportPost.AllowedScopes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "profile": .profile
            case "email": .email
            case "address": .address
            case "phone": .phone
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .profile: "profile"
        case .email: "email"
        case .address: "address"
        case .phone: "phone"
        case .other(let value): value
        }
    }
}

extension Auth0.ClientOidcSupportPost {
    public enum AllowedScopes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case profile
        case email
        case address
        case phone
        case other(String)
    }
}
