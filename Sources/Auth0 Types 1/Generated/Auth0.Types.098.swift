public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientMyOrganizationThirdPartyClientAccessConfiguration: Hashable, Sendable, JSON.Coded {
        public let defaultValue: Auth0.ClientMyOrganizationThirdPartyClientAccessConfiguration.DefaultValue
        public var allowedValues: [Auth0.ClientMyOrganizationThirdPartyClientAccessConfiguration.AllowedValues]

        public init(allowedValues: [Auth0.ClientMyOrganizationThirdPartyClientAccessConfiguration.AllowedValues]) {
            self.allowedValues = allowedValues
            self.defaultValue = .block
        }

        private init(
            defaultValue: Auth0.ClientMyOrganizationThirdPartyClientAccessConfiguration.DefaultValue,
            allowedValues: [Auth0.ClientMyOrganizationThirdPartyClientAccessConfiguration.AllowedValues]
        ) {
            self.defaultValue = defaultValue
            self.allowedValues = allowedValues
        }
    }
}

extension Auth0.ClientMyOrganizationThirdPartyClientAccessConfiguration.DefaultValue {
    public var description: String { rawValue }
}

extension Auth0.ClientMyOrganizationThirdPartyClientAccessConfiguration.AllowedValues {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "block": .block
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .block: "block"
        case .other(let value): value
        }
    }
}

extension Auth0.ClientMyOrganizationThirdPartyClientAccessConfiguration {
    public enum DefaultValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case block
    }
}

extension Auth0.ClientMyOrganizationThirdPartyClientAccessConfiguration {
    public enum AllowedValues: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case block
        case other(String)
    }
}
