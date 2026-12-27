public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientSessionTransferConfiguration: Hashable, Sendable, JSON.Coded {
        public var canCreateSessionTransferToken: Bool?
        public var enforceCascadeRevocation: Bool?
        public var allowedAuthenticationMethods: [Auth0.ClientSessionTransferConfiguration.AllowedAuthenticationMethods]?
        public var enforceDeviceBinding: Auth0.ClientSessionTransferConfiguration.EnforceDeviceBinding?
        public var allowRefreshToken: Bool?
        public var enforceOnlineRefreshTokens: Bool?
        public var delegation: Auth0.ClientSessionTransferDelegationConfiguration?

        public init(
            canCreateSessionTransferToken: Bool? = nil,
            enforceCascadeRevocation: Bool? = nil,
            allowedAuthenticationMethods: [Auth0.ClientSessionTransferConfiguration.AllowedAuthenticationMethods]? = nil,
            enforceDeviceBinding: Auth0.ClientSessionTransferConfiguration.EnforceDeviceBinding? = nil,
            allowRefreshToken: Bool? = nil,
            enforceOnlineRefreshTokens: Bool? = nil,
            delegation: Auth0.ClientSessionTransferDelegationConfiguration? = nil
        ) {
            self.canCreateSessionTransferToken = canCreateSessionTransferToken
            self.enforceCascadeRevocation = enforceCascadeRevocation
            self.allowedAuthenticationMethods = allowedAuthenticationMethods
            self.enforceDeviceBinding = enforceDeviceBinding
            self.allowRefreshToken = allowRefreshToken
            self.enforceOnlineRefreshTokens = enforceOnlineRefreshTokens
            self.delegation = delegation
        }
    }
}

extension Auth0.ClientSessionTransferConfiguration.AllowedAuthenticationMethods {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cookie": .cookie
            case "query": .query
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cookie: "cookie"
        case .query: "query"
        case .other(let value): value
        }
    }
}

extension Auth0.ClientSessionTransferConfiguration.EnforceDeviceBinding {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ip": .ip
            case "asn": .asn
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ip: "ip"
        case .asn: "asn"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension Auth0.ClientSessionTransferConfiguration {
    public enum AllowedAuthenticationMethods: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cookie
        case query
        case other(String)
    }
}

extension Auth0.ClientSessionTransferConfiguration {
    public enum EnforceDeviceBinding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ip
        case asn
        case none
        case other(String)
    }
}
