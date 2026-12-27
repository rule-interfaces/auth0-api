public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct B2bIntegrationConfiguration: Hashable, Sendable, JSON.Coded {
        public var ssoProfiles: [String]?
        public var integrationType: Auth0.B2bIntegrationConfiguration.IntegrationType?

        public init(ssoProfiles: [String]? = nil, integrationType: Auth0.B2bIntegrationConfiguration.IntegrationType? = nil) {
            self.ssoProfiles = ssoProfiles
            self.integrationType = integrationType
        }
    }
}

extension Auth0.B2bIntegrationConfiguration.IntegrationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "custom_auth_server": .customAuthServer
            case "third_party": .thirdParty
            case "application": .application
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .customAuthServer: "custom_auth_server"
        case .thirdParty: "third_party"
        case .application: "application"
        case .other(let value): value
        }
    }
}

extension Auth0.B2bIntegrationConfiguration {
    public enum IntegrationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case customAuthServer
        case thirdParty
        case application
        case other(String)
    }
}
